import 'dart:async';
import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/menus/glass_menu_panel.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// Long-press [child] to lift it and show a glass menu, like iOS context
/// menus.
class GlassAndroidContextMenu extends StatefulWidget {
  /// Creates a context menu.
  const GlassAndroidContextMenu({
    super.key,
    required this.entries,
    required this.child,
    this.previewBuilder,
    this.onPreviewTap,
    this.borderRadius = 18,
    this.menuWidth = 250,
    this.barrierColor,
    this.style,
  });

  /// The menu entries.
  final List<GlassAndroidMenuEntry> entries;

  /// The widget to long-press.
  final Widget child;

  /// Builds the lifted preview. Defaults to [child].
  final WidgetBuilder? previewBuilder;

  /// Called when the lifted preview is tapped.
  final VoidCallback? onPreviewTap;

  /// Corner radius of the lifted preview.
  final double borderRadius;

  /// Width of the menu.
  final double menuWidth;

  /// Color drawn over the page while open.
  final Color? barrierColor;

  /// Colors, text styles and radius of the menu. Wins over
  /// [GlassAndroidThemeData.menu].
  final GlassAndroidMenuStyle? style;

  @override
  State<GlassAndroidContextMenu> createState() => _GlassContextMenuState();
}

class _GlassContextMenuState extends State<GlassAndroidContextMenu>
    with SingleTickerProviderStateMixin {
  late final AnimationController _press = .unbounded(vsync: this);
  bool _open = false;

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  Future<void> _show() async {
    unawaited(HapticFeedback.mediumImpact());
    final rect = glassRectOf(context);
    setState(() => _open = true);
    _press.value = 0;
    await Navigator.of(context, rootNavigator: true).push(
      GlassAndroidPopupRoute<void>(
        duration: const Duration(milliseconds: 480),
        builder: (context) => _ContextMenuLayout(
          rect: rect,
          entries: widget.entries,
          radius: widget.borderRadius,
          menuWidth: widget.menuWidth,
          onPreviewTap: widget.onPreviewTap,
          barrierColor: widget.barrierColor,
          style: widget.style,
          preview: widget.previewBuilder?.call(context) ?? widget.child,
        ),
      ),
    );
    if (mounted) setState(() => _open = false);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressDown: (_) => _press.spring(1, desc: glassSmooth),
      onLongPressCancel: () => _press.spring(0),
      onLongPressStart: (_) => _show(),
      child: Opacity(
        opacity: _open ? 0 : 1,
        child: AnimatedBuilder(
          animation: _press,
          builder: (context, child) =>
              Transform.scale(scale: 1 - 0.05 * _press.value, child: child),
          child: widget.child,
        ),
      ),
    );
  }
}

class _ContextMenuLayout extends StatelessWidget {
  const _ContextMenuLayout({
    required this.rect,
    required this.entries,
    required this.radius,
    required this.menuWidth,
    required this.preview,
    this.onPreviewTap,
    this.barrierColor,
    this.style,
  });

  final Rect rect;
  final List<GlassAndroidMenuEntry> entries;
  final double radius;
  final double menuWidth;
  final Widget preview;
  final VoidCallback? onPreviewTap;
  final Color? barrierColor;
  final GlassAndroidMenuStyle? style;

  @override
  Widget build(BuildContext context) {
    final animation = ModalRoute.of(context)!.animation!;
    final size = MediaQuery.sizeOf(context);
    final pad = MediaQuery.paddingOf(context);
    const gap = 12.0;
    const margin = 12.0;
    final top = pad.top + margin;
    final bottom = size.height - pad.bottom - margin;
    final width = math.min(menuWidth, size.width - margin * 2);
    final menuHeight = GlassAndroidMenuPanel.heightOf(entries);
    var target = rect;
    var below = true;
    if (rect.bottom + gap + menuHeight > bottom) {
      if (rect.top - gap - menuHeight >= top) {
        below = false;
      } else {
        final shift = rect.bottom + gap + menuHeight - bottom;
        final dy = math.min(shift, math.max(rect.top - top, 0.0));
        target = rect.shift(Offset(0, -dy));
      }
    }
    final maxMenu = below
        ? bottom - target.bottom - gap
        : target.top - gap - top;
    final alignRight = rect.center.dx > size.width / 2;
    final left = (alignRight ? target.right - width : target.left).clamp(
      margin,
      size.width - width - margin,
    );
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final a = animation.value;
        final v = glassCurve(animation);
        final current = Rect.lerp(rect, target, v)!;
        final grow = 1 + 0.03 * v;
        return Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: ColoredBox(
                  color: barrierColor != null
                      ? barrierColor!.withValues(alpha: barrierColor!.a * a)
                      : GlassAndroidPalette.of(context).brightness == .dark
                      ? .fromRGBO(0, 0, 0, 0.4 * a)
                      : .fromRGBO(0, 0, 0, 0.18 * a),
                ),
              ),
            ),
            Positioned.fromRect(
              rect: current,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  onPreviewTap?.call();
                },
                child: Transform.scale(
                  scale: grow,
                  child: ClipRRect(
                    borderRadius: .circular(radius),
                    child: preview,
                  ),
                ),
              ),
            ),
            Positioned(
              left: left,
              top: below ? current.bottom + gap : null,
              bottom: below ? null : size.height - current.top + gap,
              child: Transform.scale(
                scale: 0.3 + 0.7 * v,
                alignment: Alignment(alignRight ? 1 : -1, below ? -1 : 1),
                child: GlassAndroidMenuPanel(
                  entries: entries,
                  width: width,
                  maxHeight: maxMenu,
                  opacity: (a * 2 - 0.4).clamp(0.0, 1.0),
                  style: style,
                  onSelected: (item) {
                    Navigator.pop(context);
                    item.onTap?.call();
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
