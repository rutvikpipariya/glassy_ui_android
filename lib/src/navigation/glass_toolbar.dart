import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// One icon of a [GlassAndroidToolbarGroup].
class GlassAndroidToolbarItem {
  /// Creates a toolbar item. A `null` [onPressed] disables it.
  const GlassAndroidToolbarItem({
    required this.icon,
    this.onPressed,
    this.color,
    this.semanticLabel,
  });

  /// The icon.
  final IconData icon;

  /// Called on tap. `null` disables the item.
  final VoidCallback? onPressed;

  /// Icon color. Defaults to the style's foreground color.
  final Color? color;

  /// Read by screen readers.
  final String? semanticLabel;
}

/// Toolbar icons grouped in one Liquid Glass capsule.
class GlassAndroidToolbarGroup extends StatelessWidget {
  /// Creates a group.
  const GlassAndroidToolbarGroup({
    super.key,
    required this.items,
    this.height,
    this.style,
  });

  /// The icons, left to right.
  final List<GlassAndroidToolbarItem> items;

  /// Height of the capsule. Defaults to 48.
  final double? height;

  /// Colors and sizes. Wins over [GlassAndroidThemeData.iconButton].
  final GlassAndroidButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    final s =
        (GlassAndroidTheme.of(context).iconButton ??
                const GlassAndroidButtonStyle())
            .merge(style);
    final h = height ?? s.height ?? 48;
    return GlassAndroidPress(
      pressedScale: s.pressedScale ?? 1.05,
      builder: (context, t) => SizedBox(
        height: h,
        child: LiquidGlass(
          borderRadius: s.borderRadius,
          settings: glassPressedSettings(
            glassSurface(
              context,
              glass: s.glass,
              background: s.backgroundColor,
            ),
            t,
          ),
          child: Padding(
            padding: s.padding ?? const .symmetric(horizontal: 6),
            child: Row(
              mainAxisSize: .min,
              children: [
                for (final item in items)
                  _ToolbarButton(item: item, height: h, style: s),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolbarButton extends StatefulWidget {
  const _ToolbarButton({
    required this.item,
    required this.height,
    required this.style,
  });

  final GlassAndroidToolbarItem item;
  final double height;
  final GlassAndroidButtonStyle style;

  @override
  State<_ToolbarButton> createState() => _ToolbarButtonState();
}

class _ToolbarButtonState extends State<_ToolbarButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s = widget.style;
    final enabled = widget.item.onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.item.semanticLabel,
      child: GestureDetector(
        behavior: .opaque,
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        onTapUp: enabled
            ? (_) {
                setState(() => _pressed = false);
                widget.item.onPressed?.call();
              }
            : null,
        child: SizedBox(
          width: 42,
          height: widget.height,
          child: AnimatedScale(
            scale: _pressed ? 0.86 : 1,
            duration: const Duration(milliseconds: 120),
            child: Icon(
              widget.item.icon,
              size: s.iconSize ?? 20,
              color: !enabled
                  ? s.disabledForegroundColor ?? palette.tertiaryLabel
                  : (widget.item.color ?? s.foregroundColor ?? palette.label),
            ),
          ),
        ),
      ),
    );
  }
}

/// A row of glass buttons and groups with an optional centered widget, for
/// the bottom of a [GlassAndroidScaffold].
class GlassAndroidToolbar extends StatelessWidget {
  /// Creates a toolbar.
  const GlassAndroidToolbar({
    super.key,
    this.leading = const [],
    this.center,
    this.trailing = const [],
    this.spacing = 8,
  });

  /// Widgets on the left.
  final List<Widget> leading;

  /// Widget in the middle.
  final Widget? center;

  /// Widgets on the right.
  final List<Widget> trailing;

  /// Space between widgets.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    List<Widget> spaced(List<Widget> items) => [
      for (var i = 0; i < items.length; i++) ...[
        if (i > 0) SizedBox(width: spacing),
        items[i],
      ],
    ];
    return Row(
      children: [
        ...spaced(leading),
        Expanded(
          child: center == null
              ? const SizedBox.shrink()
              : Padding(
                  padding: const .symmetric(horizontal: 8),
                  child: Center(child: center),
                ),
        ),
        ...spaced(trailing),
      ],
    );
  }
}
