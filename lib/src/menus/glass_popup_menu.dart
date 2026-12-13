import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/menus/glass_menu_panel.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';

/// Opens a glass menu next to [anchor], a rectangle in global coordinates.
///
/// Usually you use [GlassAndroidPopupMenu], which finds the anchor for you.
Future<void> showGlassAndroidMenu({
  required BuildContext context,
  required Rect anchor,
  required List<GlassAndroidMenuEntry> entries,
  double width = 250,
  GlassAndroidMenuStyle? style,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    GlassAndroidPopupRoute<void>(
      builder: (context) => _GlassMenuLayout(
        anchor: anchor,
        entries: entries,
        width: width,
        style: style,
      ),
    ),
  );
}

/// Opens a glass menu under the widget [builder] returns.
///
/// ```dart
/// GlassAndroidPopupMenu(
///   entries: [
///     GlassAndroidMenuItem(label: 'Share', icon: CupertinoIcons.share, onTap: share),
///     const GlassAndroidMenuDivider(),
///     GlassAndroidMenuItem(label: 'Delete', destructive: true, onTap: delete),
///   ],
///   builder: (context, open) => GlassAndroidIconButton(
///     icon: CupertinoIcons.ellipsis,
///     onPressed: open,
///   ),
/// )
/// ```
class GlassAndroidPopupMenu extends StatelessWidget {
  /// Creates a popup menu.
  const GlassAndroidPopupMenu({
    super.key,
    required this.entries,
    required this.builder,
    this.width = 250,
    this.style,
  });

  /// The menu entries.
  final List<GlassAndroidMenuEntry> entries;

  /// Builds the button. Call `open` to show the menu.
  final Widget Function(BuildContext context, VoidCallback open) builder;

  /// Width of the menu.
  final double width;

  /// Colors, text styles and radius. Wins over [GlassAndroidThemeData.menu].
  final GlassAndroidMenuStyle? style;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => builder(
        context,
        () => showGlassAndroidMenu(
          context: context,
          anchor: glassRectOf(context),
          entries: entries,
          width: width,
          style: style,
        ),
      ),
    );
  }
}

class _GlassMenuLayout extends StatelessWidget {
  const _GlassMenuLayout({
    required this.anchor,
    required this.entries,
    required this.width,
    this.style,
  });

  final Rect anchor;
  final List<GlassAndroidMenuEntry> entries;
  final double width;
  final GlassAndroidMenuStyle? style;

  void _select(BuildContext context, GlassAndroidMenuItem item) {
    Navigator.pop(context);
    item.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final animation = ModalRoute.of(context)!.animation!;
    final size = MediaQuery.sizeOf(context);
    final pad = MediaQuery.paddingOf(context);
    const gap = 8.0;
    const margin = 10.0;
    final panelWidth = math.min(width, size.width - margin * 2);
    final height = GlassAndroidMenuPanel.heightOf(entries);
    final top = pad.top + margin;
    final bottom = size.height - pad.bottom - margin;
    final spaceBelow = bottom - anchor.bottom - gap;
    final spaceAbove = anchor.top - gap - top;
    final below = height <= spaceBelow || spaceBelow >= spaceAbove;
    final alignRight = anchor.center.dx > size.width / 2;
    final left = (alignRight ? anchor.right - panelWidth : anchor.left).clamp(
      margin,
      size.width - panelWidth - margin,
    );
    final origin = Alignment(
      (((anchor.center.dx - left) / panelWidth) * 2 - 1).clamp(-1.0, 1.0),
      below ? -1 : 1,
    );
    return Stack(
      children: [
        Positioned(
          left: left,
          top: below ? anchor.bottom + gap : null,
          bottom: below ? null : size.height - anchor.top + gap,
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, _) {
              final v = glassCurve(animation);
              return Transform.scale(
                scale: 0.25 + 0.75 * v,
                alignment: origin,
                child: GlassAndroidMenuPanel(
                  entries: entries,
                  width: panelWidth,
                  maxHeight: below ? spaceBelow : spaceAbove,
                  opacity: (animation.value * 2).clamp(0.0, 1.0),
                  style: style,
                  onSelected: (item) => _select(context, item),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
