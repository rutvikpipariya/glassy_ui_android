import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// How a [GlassAndroidButton] is drawn.
enum GlassAndroidButtonVariant {
  /// Clear glass with a label in the text color.
  glass,

  /// Glass tinted with the accent color, label in the accent color.
  glassProminent,

  /// Clear glass with a label in the accent color.
  bordered,

  /// Same as [glassProminent], used for the default action of alerts.
  borderedProminent,

  /// No glass, only the label.
  plain,
}

/// Height, font size and padding presets of a [GlassAndroidButton].
enum GlassAndroidButtonSize {
  /// 34 high.
  small(34, 15, 14),

  /// 44 high.
  medium(44, 17, 18),

  /// 52 high.
  large(52, 17, 22);

  const GlassAndroidButtonSize(this.height, this.fontSize, this.padding);

  /// Height of the button.
  final double height;

  /// Font size of the label.
  final double fontSize;

  /// Horizontal padding around the label.
  final double padding;
}

/// A Liquid Glass button with a label and an optional icon.
///
/// ```dart
/// GlassAndroidButton(
///   label: 'Continue',
///   variant: .glassProminent,
///   style: const GlassAndroidButtonStyle(
///     backgroundColor: Color(0xFF7C4DFF),
///     foregroundColor: Color(0xFFFFFFFF),
///   ),
///   onPressed: () {},
/// )
/// ```
class GlassAndroidButton extends StatelessWidget {
  /// Creates a button. A `null` [onPressed] disables it.
  const GlassAndroidButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = .glass,
    this.size = .medium,
    this.expand = false,
    this.color,
    this.destructive = false,
    this.bold,
    this.style,
  });

  /// The text on the button. Can be empty for an icon-only button.
  final String label;

  /// Called on tap. `null` disables the button.
  final VoidCallback? onPressed;

  /// Icon before the label.
  final IconData? icon;

  /// How the button is drawn.
  final GlassAndroidButtonVariant variant;

  /// Height, font size and padding preset.
  final GlassAndroidButtonSize size;

  /// Whether the button fills the available width.
  final bool expand;

  /// Accent of the button: label color and, for prominent variants, tint.
  final Color? color;

  /// Uses the destructive color.
  final bool destructive;

  /// Bold label. Defaults to `true` for prominent variants.
  final bool? bold;

  /// Colors, text style and sizes. Wins over [GlassAndroidThemeData.button].
  final GlassAndroidButtonStyle? style;

  bool get _prominent =>
      variant == .glassProminent || variant == .borderedProminent;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).button ??
                const GlassAndroidButtonStyle())
            .merge(style);
    final accent =
        color ?? (destructive ? palette.destructive : palette.accent);
    final enabled = onPressed != null;
    final base =
        s.foregroundColor ??
        (variant == .glass
            ? (destructive ? palette.destructive : (color ?? palette.label))
            : accent);
    final foreground = enabled
        ? base
        : s.disabledForegroundColor ?? base.withValues(alpha: base.a * 0.4);
    final height = s.height ?? size.height;
    final content = Padding(
      padding: s.padding ?? .symmetric(horizontal: size.padding),
      child: Row(
        mainAxisSize: expand ? .max : .min,
        mainAxisAlignment: .center,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: s.iconSize ?? size.fontSize + 1,
              color: foreground,
            ),
            if (label.isNotEmpty) const SizedBox(width: 6),
          ],
          if (label.isNotEmpty)
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: .ellipsis,
                style: glassText(
                  context,
                  TextStyle(
                    fontSize: size.fontSize,
                    fontWeight: (bold ?? _prominent) ? .w600 : .w500,
                    letterSpacing: -0.4,
                  ),
                  s.textStyle,
                ).copyWith(color: foreground),
              ),
            ),
        ],
      ),
    );
    final button = GlassAndroidPress(
      onTap: onPressed,
      pressedScale:
          s.pressedScale ?? (variant == .plain ? 1 : (expand ? 1.03 : 1.08)),
      builder: (context, t) {
        final surface = glassSurface(
          context,
          glass: s.glass,
          background:
              s.backgroundColor ??
              (_prominent ? accent.withValues(alpha: 0.12) : null),
        );
        final body = switch (variant) {
          .plain => Opacity(
            opacity: 1 - 0.6 * t.clamp(0.0, 1.0),
            child: content,
          ),
          _ => LiquidGlass(
            borderRadius: s.borderRadius,
            settings: glassPressedSettings(surface, t),
            child: content,
          ),
        };
        return SizedBox(
          height: height,
          width: expand ? .infinity : null,
          child: body,
        );
      },
    );
    return Semantics(
      button: true,
      enabled: enabled,
      child: IgnorePointer(ignoring: !enabled, child: button),
    );
  }
}

/// A circular Liquid Glass button with an icon.
class GlassAndroidIconButton extends StatelessWidget {
  /// Creates an icon button. A `null` [onPressed] disables it.
  const GlassAndroidIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.semanticLabel,
    this.size,
    this.iconSize,
    this.color,
    this.style,
  });

  /// The icon.
  final IconData icon;

  /// Called on tap. `null` disables the button.
  final VoidCallback? onPressed;

  /// Read by screen readers.
  final String? semanticLabel;

  /// Width and height. Defaults to 44.
  final double? size;

  /// Size of the icon. Defaults to 19.
  final double? iconSize;

  /// Icon color, a shortcut for [GlassAndroidButtonStyle.foregroundColor].
  final Color? color;

  /// Colors and sizes. Wins over [GlassAndroidThemeData.iconButton].
  final GlassAndroidButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    final s =
        (GlassAndroidTheme.of(context).iconButton ??
                const GlassAndroidButtonStyle())
            .merge(style);
    final palette = GlassAndroidPalette.of(context);
    final enabled = onPressed != null;
    final base = color ?? s.foregroundColor ?? palette.label;
    final foreground = enabled
        ? base
        : s.disabledForegroundColor ?? palette.tertiaryLabel;
    final dimension = size ?? s.height ?? 44;
    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      child: IgnorePointer(
        ignoring: !enabled,
        child: GlassAndroidPress(
          onTap: onPressed,
          pressedScale: s.pressedScale ?? 1.12,
          builder: (context, t) => Center(
            widthFactor: 1,
            heightFactor: 1,
            child: SizedBox.square(
              dimension: dimension,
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
                child: Center(
                  child: Icon(
                    icon,
                    size: iconSize ?? s.iconSize ?? 19,
                    color: foreground,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Several icons in one Liquid Glass capsule, each with its own action.
class GlassAndroidButtonGroup extends StatelessWidget {
  /// Creates a button group. [onPressed] gets the index of the tapped icon.
  const GlassAndroidButtonGroup({
    super.key,
    required this.icons,
    this.onPressed,
    this.height,
    this.style,
  });

  /// The icons, left to right.
  final List<IconData> icons;

  /// Called with the index of the tapped icon.
  final ValueChanged<int>? onPressed;

  /// Height of the group. Defaults to 44.
  final double? height;

  /// Colors and sizes. Wins over [GlassAndroidThemeData.iconButton].
  final GlassAndroidButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    final s =
        (GlassAndroidTheme.of(context).iconButton ??
                const GlassAndroidButtonStyle())
            .merge(style);
    final color = s.foregroundColor ?? GlassAndroidPalette.of(context).label;
    return GlassAndroidPress(
      pressedScale: s.pressedScale ?? 1.06,
      builder: (context, t) => SizedBox(
        height: height ?? s.height ?? 44,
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
                for (var i = 0; i < icons.length; i++)
                  GestureDetector(
                    behavior: .opaque,
                    onTap: onPressed == null ? null : () => onPressed!(i),
                    child: SizedBox(
                      width: 38,
                      height: .infinity,
                      child: Icon(
                        icons[i],
                        size: s.iconSize ?? 19,
                        color: color,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A Liquid Glass capsule with a bold text label, for app bar actions such as
/// "Done" or "Edit".
class GlassAndroidTextButton extends StatelessWidget {
  /// Creates a text button. A `null` [onPressed] disables it.
  const GlassAndroidTextButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.prominent = false,
    this.style,
  });

  /// The text.
  final String label;

  /// Called on tap. `null` disables the button.
  final VoidCallback? onPressed;

  /// Uses the accent color for the text and a light accent tint.
  final bool prominent;

  /// Colors, text style and sizes. Wins over [GlassAndroidThemeData.button].
  final GlassAndroidButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).button ??
                const GlassAndroidButtonStyle())
            .merge(style);
    final enabled = onPressed != null;
    final base =
        s.foregroundColor ?? (prominent ? palette.accent : palette.label);
    final foreground = enabled
        ? base
        : s.disabledForegroundColor ?? palette.tertiaryLabel;
    final surface = glassSurface(
      context,
      glass: s.glass,
      background:
          s.backgroundColor ??
          (prominent ? palette.accent.withValues(alpha: 0.12) : null),
    );
    return Semantics(
      button: true,
      enabled: enabled,
      child: IgnorePointer(
        ignoring: !enabled,
        child: GlassAndroidPress(
          onTap: onPressed,
          pressedScale: s.pressedScale ?? 1.08,
          builder: (context, t) => SizedBox(
            height: s.height ?? 44,
            child: LiquidGlass(
              borderRadius: s.borderRadius,
              settings: glassPressedSettings(surface, t),
              child: Padding(
                padding: s.padding ?? const .symmetric(horizontal: 18),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: glassText(
                      context,
                      const TextStyle(
                        fontSize: 17,
                        fontWeight: .w600,
                        letterSpacing: -0.4,
                      ),
                      s.textStyle,
                    ).copyWith(color: foreground),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A Liquid Glass back button. Pops the current route by default.
class GlassAndroidBackButton extends StatelessWidget {
  /// Creates a back button.
  const GlassAndroidBackButton({super.key, this.onPressed, this.style});

  /// Called on tap. Defaults to `Navigator.maybePop`.
  final VoidCallback? onPressed;

  /// Colors and sizes. Wins over [GlassAndroidThemeData.iconButton].
  final GlassAndroidButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    return GlassAndroidIconButton(
      icon: GlassAndroidTheme.of(context).icons.back,
      semanticLabel: 'Back',
      iconSize: style?.iconSize ?? 20,
      style: style,
      onPressed: onPressed ?? () => Navigator.maybePop(context),
    );
  }
}
