import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// A Liquid Glass minus/plus stepper. Hold a button to repeat.
class GlassAndroidStepper extends StatefulWidget {
  /// Creates a stepper. A `null` [onChanged] disables it.
  const GlassAndroidStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 100,
    this.step = 1,
    this.style,
  }) : assert(min < max);

  /// The current value.
  final double value;

  /// Called with the new value. `null` disables the stepper.
  final ValueChanged<double>? onChanged;

  /// Lowest value.
  final double min;

  /// Highest value.
  final double max;

  /// Amount added or removed per tap.
  final double step;

  /// Colors and sizes. Wins over [GlassAndroidThemeData.stepper].
  final GlassAndroidStepperStyle? style;

  @override
  State<GlassAndroidStepper> createState() => _GlassStepperState();
}

class _GlassStepperState extends State<GlassAndroidStepper> {
  Timer? _repeat;
  int _pressed = 0;

  @override
  void dispose() {
    _repeat?.cancel();
    super.dispose();
  }

  bool _can(int dir) =>
      widget.onChanged != null &&
      (dir < 0 ? widget.value > widget.min : widget.value < widget.max);

  void _apply(int dir) {
    if (!_can(dir)) return;
    glassHaptic();
    widget.onChanged?.call(
      (widget.value + dir * widget.step).clamp(widget.min, widget.max),
    );
  }

  void _start(int dir) {
    if (!_can(dir)) return;
    setState(() => _pressed = dir);
    _apply(dir);
    _repeat = Timer(const Duration(milliseconds: 420), () {
      _repeat = .periodic(const Duration(milliseconds: 90), (_) => _apply(dir));
    });
  }

  void _stop() {
    _repeat?.cancel();
    if (_pressed != 0) setState(() => _pressed = 0);
  }

  Widget _half(
    GlassAndroidPalette palette,
    GlassAndroidStepperStyle style,
    int dir,
  ) {
    final enabled = _can(dir);
    return Expanded(
      child: Semantics(
        button: true,
        enabled: enabled,
        label: dir < 0 ? 'Decrease' : 'Increase',
        child: GestureDetector(
          behavior: .opaque,
          onTapDown: (_) => _start(dir),
          onTapUp: (_) => _stop(),
          onTapCancel: _stop,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            decoration: ShapeDecoration(
              shape: const StadiumBorder(),
              color: _pressed == dir
                  ? style.pressedColor ?? palette.selectedFill
                  : const Color(0x00000000),
            ),
            child: Icon(
              dir < 0
                  ? GlassAndroidTheme.of(context).icons.decrement
                  : GlassAndroidTheme.of(context).icons.increment,
              size: style.iconSize ?? 19,
              color: enabled
                  ? style.foregroundColor ?? palette.label
                  : style.disabledForegroundColor ?? palette.tertiaryLabel,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final style =
        (GlassAndroidTheme.of(context).stepper ??
                const GlassAndroidStepperStyle())
            .merge(widget.style);
    return _Natural(
      child: SizedBox(
        width: style.width ?? 100,
        height: style.height ?? 36,
        child: LiquidGlass(
          settings: glassSurface(
            context,
            glass: style.glass,
            background: style.backgroundColor,
          ),
          child: Row(
            children: [
              _half(palette, style, -1),
              Container(
                width: 1,
                height: 18,
                color: style.separatorColor ?? palette.separator,
              ),
              _half(palette, style, 1),
            ],
          ),
        ),
      ),
    );
  }
}

/// A round checkbox that pops in a check mark.
class GlassAndroidCheckbox extends StatelessWidget {
  /// Creates a checkbox. A `null` [onChanged] disables it.
  const GlassAndroidCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.size,
    this.color,
    this.style,
  });

  /// Whether it is checked.
  final bool value;

  /// Called with the new value. `null` disables the checkbox.
  final ValueChanged<bool>? onChanged;

  /// Diameter. Defaults to 24.
  final double? size;

  /// Fill when checked, a shortcut for [GlassAndroidCheckboxStyle.activeColor].
  final Color? color;

  /// Colors and size. Wins over [GlassAndroidThemeData.checkbox].
  final GlassAndroidCheckboxStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).checkbox ??
                const GlassAndroidCheckboxStyle())
            .merge(style);
    final d = size ?? s.size ?? 24;
    return Semantics(
      checked: value,
      enabled: onChanged != null,
      child: _Natural(
        child: GestureDetector(
          behavior: .opaque,
          onTap: onChanged == null
              ? null
              : () {
                  glassHaptic();
                  onChanged!(!value);
                },
          child: Opacity(
            opacity: onChanged == null ? 0.5 : 1,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: d,
              height: d,
              decoration: BoxDecoration(
                shape: .circle,
                color: value
                    ? (color ?? s.activeColor ?? palette.accent)
                    : const Color(0x00000000),
                border: value
                    ? null
                    : .all(
                        color: s.borderColor ?? palette.tertiaryLabel,
                        width: 1.6,
                      ),
              ),
              child: AnimatedScale(
                scale: value ? 1 : 0,
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutBack,
                child: Icon(
                  GlassAndroidTheme.of(context).icons.checkmark,
                  size: d * 0.68,
                  color: s.checkColor ?? const Color(0xFFFFFFFF),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A round radio button for picking one value of a group.
class GlassAndroidRadio<T> extends StatelessWidget {
  /// Creates a radio. It is selected when [value] equals [groupValue].
  const GlassAndroidRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.size,
    this.style,
  });

  /// The value this radio stands for.
  final T value;

  /// The selected value of the group.
  final T? groupValue;

  /// Called with [value] when tapped. `null` disables the radio.
  final ValueChanged<T>? onChanged;

  /// Diameter. Defaults to 24.
  final double? size;

  /// Colors and size. Wins over [GlassAndroidThemeData.checkbox].
  final GlassAndroidCheckboxStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).checkbox ??
                const GlassAndroidCheckboxStyle())
            .merge(style);
    final d = size ?? s.size ?? 24;
    final selected = value == groupValue;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      enabled: onChanged != null,
      child: _Natural(
        child: GestureDetector(
          behavior: .opaque,
          onTap: onChanged == null
              ? null
              : () {
                  glassHaptic();
                  onChanged!(value);
                },
          child: Opacity(
            opacity: onChanged == null ? 0.5 : 1,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: d,
              height: d,
              decoration: BoxDecoration(
                shape: .circle,
                color: selected
                    ? s.activeColor ?? palette.accent
                    : const Color(0x00000000),
                border: selected
                    ? null
                    : .all(
                        color: s.borderColor ?? palette.tertiaryLabel,
                        width: 1.6,
                      ),
              ),
              child: Center(
                child: AnimatedScale(
                  scale: selected ? 1 : 0,
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutBack,
                  child: Container(
                    width: d * 0.38,
                    height: d * 0.38,
                    decoration: BoxDecoration(
                      shape: .circle,
                      color: s.checkColor ?? const Color(0xFFFFFFFF),
                    ),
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

/// A Liquid Glass text field with an optional leading icon and suffix.
class GlassAndroidTextField extends StatelessWidget {
  /// Creates a text field.
  const GlassAndroidTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.icon,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
    this.enabled = true,
    this.glass = true,
    this.height,
    this.style,
  });

  /// Controls the text.
  final TextEditingController? controller;

  /// Controls the focus.
  final FocusNode? focusNode;

  /// Gray text shown while empty.
  final String? placeholder;

  /// Icon before the text.
  final IconData? icon;

  /// Widget after the text.
  final Widget? suffix;

  /// Hides the text, for passwords.
  final bool obscureText;

  /// The keyboard to show.
  final TextInputType? keyboardType;

  /// The keyboard's action button.
  final TextInputAction? textInputAction;

  /// Called on every change.
  final ValueChanged<String>? onChanged;

  /// Called when the keyboard's action button is pressed.
  final ValueChanged<String>? onSubmitted;

  /// Focuses the field when it appears.
  final bool autofocus;

  /// Whether the field can be edited.
  final bool enabled;

  /// Liquid Glass background. `false` draws a flat fill instead.
  final bool glass;

  /// Height of the field. Defaults to 52.
  final double? height;

  /// Colors, text styles and sizes. Wins over
  /// [GlassAndroidThemeData.textField].
  final GlassAndroidTextFieldStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).textField ??
                const GlassAndroidTextFieldStyle())
            .merge(style);
    final h = height ?? s.height ?? 52;
    final radius = s.borderRadius ?? h / 2;
    final row = Row(
      children: [
        if (icon != null)
          Padding(
            padding: const .only(left: 16),
            child: Icon(
              icon,
              size: 19,
              color: s.iconColor ?? palette.secondaryLabel,
            ),
          ),
        Expanded(
          child: CupertinoTextField(
            controller: controller,
            focusNode: focusNode,
            placeholder: placeholder,
            obscureText: obscureText,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            autofocus: autofocus,
            enabled: enabled,
            decoration: null,
            padding: .symmetric(horizontal: icon == null ? 18 : 10),
            style: glassText(
              context,
              GlassAndroidTextStyles.body(context),
              s.textStyle,
            ),
            placeholderStyle: glassText(
              context,
              GlassAndroidTextStyles.body(context)
                  .copyWith(color: palette.secondaryLabel),
              s.placeholderStyle,
            ),
            cursorColor: s.cursorColor ?? palette.accent,
          ),
        ),
        if (suffix != null)
          Padding(padding: const .only(right: 12), child: suffix),
      ],
    );
    return SizedBox(
      height: h,
      child: glass
          ? LiquidGlass(
              borderRadius: radius,
              settings: glassSurface(
                context,
                glass: s.glass,
                background: s.backgroundColor,
              ),
              child: row,
            )
          : DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: .circular(radius),
                color: s.backgroundColor ?? palette.fill,
              ),
              child: row,
            ),
    );
  }
}

/// Page dots in an optional Liquid Glass capsule.
class GlassAndroidPageControl extends StatelessWidget {
  /// Creates a page control.
  const GlassAndroidPageControl({
    super.key,
    required this.count,
    required this.index,
    this.onChanged,
    this.glass = true,
    this.color,
    this.style,
  });

  /// Number of pages.
  final int count;

  /// Index of the current page.
  final int index;

  /// Called with the index of a tapped dot.
  final ValueChanged<int>? onChanged;

  /// Draws the capsule behind the dots.
  final bool glass;

  /// Dot color, a shortcut for [GlassAndroidPageControlStyle.activeColor].
  final Color? color;

  /// Colors. Wins over [GlassAndroidThemeData.pageControl].
  final GlassAndroidPageControlStyle? style;

  @override
  Widget build(BuildContext context) {
    final s =
        (GlassAndroidTheme.of(context).pageControl ??
                const GlassAndroidPageControlStyle())
            .merge(style);
    final active =
        color ?? s.activeColor ?? GlassAndroidPalette.of(context).label;
    final inactive = s.inactiveColor ?? active.withValues(alpha: 0.3);
    final row = Padding(
      padding: const .symmetric(horizontal: 8),
      child: Row(
        mainAxisSize: .min,
        children: [
          for (var i = 0; i < count; i++)
            GestureDetector(
              behavior: .opaque,
              onTap: onChanged == null ? null : () => onChanged!(i),
              child: Padding(
                padding: const .symmetric(horizontal: 4, vertical: 10),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  width: i == index ? 18 : 7,
                  height: 7,
                  decoration: ShapeDecoration(
                    shape: const StadiumBorder(),
                    color: i == index ? active : inactive,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
    return Semantics(
      value: 'Page ${index + 1} of $count',
      child: SizedBox(
        height: 28,
        child: glass
            ? LiquidGlass(
                settings: glassSurface(
                  context,
                  glass: s.glass,
                  background: s.backgroundColor,
                ),
                child: row,
              )
            : row,
      ),
    );
  }
}

/// A thin capsule progress bar that animates to its value.
class GlassAndroidProgressBar extends StatelessWidget {
  /// Creates a progress bar.
  const GlassAndroidProgressBar({
    super.key,
    required this.value,
    this.color,
    this.height,
    this.style,
  });

  /// Progress from 0 to 1.
  final double value;

  /// Fill color, a shortcut for [GlassAndroidProgressBarStyle.color].
  final Color? color;

  /// Thickness. Defaults to 5.
  final double? height;

  /// Colors and thickness. Wins over [GlassAndroidThemeData.progressBar].
  final GlassAndroidProgressBarStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).progressBar ??
                const GlassAndroidProgressBarStyle())
            .merge(style);
    return Semantics(
      value: '${(value.clamp(0.0, 1.0) * 100).round()}%',
      child: SizedBox(
        height: height ?? s.height ?? 5,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: value.clamp(0.0, 1.0)),
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          builder: (context, v, _) => LayoutBuilder(
            builder: (context, c) => Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      shape: const StadiumBorder(),
                      color: s.trackColor ?? palette.fill,
                    ),
                  ),
                ),
                SizedBox(
                  width: c.maxWidth * v,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      shape: const StadiumBorder(),
                      color: color ?? s.color ?? palette.accent,
                    ),
                    child: const SizedBox.expand(),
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

/// A red dot or count on the top right corner of [child].
class GlassAndroidBadge extends StatelessWidget {
  /// Creates a badge. Without [count] it is a plain dot.
  const GlassAndroidBadge({
    super.key,
    required this.child,
    this.count,
    this.show = true,
    this.style,
  });

  /// The widget the badge sits on.
  final Widget child;

  /// The number to show. Over 99 shows "99+".
  final int? count;

  /// Shows or hides the badge with an animation.
  final bool show;

  /// Colors and text style. Wins over [GlassAndroidThemeData.badge].
  final GlassAndroidBadgeStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).badge ?? const GlassAndroidBadgeStyle())
            .merge(style);
    final label = count == null ? null : (count! > 99 ? '99+' : '$count');
    return Stack(
      clipBehavior: .none,
      children: [
        child,
        Positioned(
          top: label == null ? -1 : -5,
          right: label == null ? -1 : -7,
          child: AnimatedScale(
            scale: show ? 1 : 0,
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutBack,
            child: Container(
              constraints: BoxConstraints(
                minWidth: label == null ? 10 : 20,
                minHeight: label == null ? 10 : 20,
              ),
              padding: .symmetric(horizontal: label == null ? 0 : 6),
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                color: s.backgroundColor ?? palette.destructive,
              ),
              child: label == null
                  ? null
                  : Center(
                      widthFactor: 1,
                      child: Text(
                        label,
                        style:
                            glassText(
                              context,
                              const TextStyle(fontSize: 12, fontWeight: .w600),
                              s.textStyle,
                            ).copyWith(
                              color:
                                  s.foregroundColor ??
                                  s.textStyle?.color ??
                                  const Color(0xFFFFFFFF),
                            ),
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Natural extends StatelessWidget {
  const _Natural({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Center(widthFactor: 1, heightFactor: 1, child: child);
}
