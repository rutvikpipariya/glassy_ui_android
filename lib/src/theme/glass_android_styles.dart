import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';

/// Colors, text styles and sizes of buttons: [GlassAndroidButton], [GlassAndroidIconButton], [GlassAndroidTextButton], [GlassAndroidButtonGroup] and [GlassAndroidBackButton].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidButtonStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidButtonStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.disabledForegroundColor,
    this.textStyle,
    this.iconSize,
    this.height,
    this.padding,
    this.borderRadius,
    this.pressedScale,
    this.glass,
  });

  /// Fill of the glass. Use a translucent color to keep the glass visible, or an opaque one for a solid button.
  final Color? backgroundColor;

  /// Color of the label and icon.
  final Color? foregroundColor;

  /// Color of the label and icon while the button is disabled.
  final Color? disabledForegroundColor;

  /// Style of the label. Its color is replaced by [foregroundColor] when that is set.
  final TextStyle? textStyle;

  /// Size of the icon.
  final double? iconSize;

  /// Height of the button. For icon buttons this is also the width.
  final double? height;

  /// Space around the label and icon.
  final EdgeInsetsGeometry? padding;

  /// Corner radius. By default the button is a capsule.
  final double? borderRadius;

  /// How much the button grows while pressed, for example `1.08`. Use `1` for no growth.
  final double? pressedScale;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidButtonStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? disabledForegroundColor,
    TextStyle? textStyle,
    double? iconSize,
    double? height,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
    double? pressedScale,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidButtonStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
      textStyle: textStyle ?? this.textStyle,
      iconSize: iconSize ?? this.iconSize,
      height: height ?? this.height,
      padding: padding ?? this.padding,
      borderRadius: borderRadius ?? this.borderRadius,
      pressedScale: pressedScale ?? this.pressedScale,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidButtonStyle merge(GlassAndroidButtonStyle? other) {
    if (other == null) return this;
    return GlassAndroidButtonStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      foregroundColor: other.foregroundColor ?? foregroundColor,
      disabledForegroundColor:
          other.disabledForegroundColor ?? disabledForegroundColor,
      textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
      iconSize: other.iconSize ?? iconSize,
      height: other.height ?? height,
      padding: other.padding ?? padding,
      borderRadius: other.borderRadius ?? borderRadius,
      pressedScale: other.pressedScale ?? pressedScale,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidButtonStyle &&
      other.backgroundColor == backgroundColor &&
      other.foregroundColor == foregroundColor &&
      other.disabledForegroundColor == disabledForegroundColor &&
      other.textStyle == textStyle &&
      other.iconSize == iconSize &&
      other.height == height &&
      other.padding == padding &&
      other.borderRadius == borderRadius &&
      other.pressedScale == pressedScale &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    disabledForegroundColor,
    textStyle,
    iconSize,
    height,
    padding,
    borderRadius,
    pressedScale,
    glass,
  );
}

/// Colors, text styles and sizes of [GlassAndroidSegmentedControl].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidSegmentedControlStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidSegmentedControlStyle({
    this.backgroundColor,
    this.selectedColor,
    this.selectedForegroundColor,
    this.unselectedForegroundColor,
    this.selectedTextStyle,
    this.unselectedTextStyle,
    this.height,
    this.borderRadius,
    this.glass,
  });

  /// Fill of the glass track behind the segments.
  final Color? backgroundColor;

  /// Fill of the pill behind the selected segment.
  final Color? selectedColor;

  /// Text color of the selected segment.
  final Color? selectedForegroundColor;

  /// Text color of the other segments.
  final Color? unselectedForegroundColor;

  /// Text style of the selected segment.
  final TextStyle? selectedTextStyle;

  /// Text style of the other segments.
  final TextStyle? unselectedTextStyle;

  /// Height of the control.
  final double? height;

  /// Corner radius of the track. By default it is a capsule.
  final double? borderRadius;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidSegmentedControlStyle copyWith({
    Color? backgroundColor,
    Color? selectedColor,
    Color? selectedForegroundColor,
    Color? unselectedForegroundColor,
    TextStyle? selectedTextStyle,
    TextStyle? unselectedTextStyle,
    double? height,
    double? borderRadius,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidSegmentedControlStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedForegroundColor:
          selectedForegroundColor ?? this.selectedForegroundColor,
      unselectedForegroundColor:
          unselectedForegroundColor ?? this.unselectedForegroundColor,
      selectedTextStyle: selectedTextStyle ?? this.selectedTextStyle,
      unselectedTextStyle: unselectedTextStyle ?? this.unselectedTextStyle,
      height: height ?? this.height,
      borderRadius: borderRadius ?? this.borderRadius,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidSegmentedControlStyle merge(
    GlassAndroidSegmentedControlStyle? other,
  ) {
    if (other == null) return this;
    return GlassAndroidSegmentedControlStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      selectedColor: other.selectedColor ?? selectedColor,
      selectedForegroundColor:
          other.selectedForegroundColor ?? selectedForegroundColor,
      unselectedForegroundColor:
          other.unselectedForegroundColor ?? unselectedForegroundColor,
      selectedTextStyle:
          selectedTextStyle?.merge(other.selectedTextStyle) ??
          other.selectedTextStyle,
      unselectedTextStyle:
          unselectedTextStyle?.merge(other.unselectedTextStyle) ??
          other.unselectedTextStyle,
      height: other.height ?? height,
      borderRadius: other.borderRadius ?? borderRadius,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidSegmentedControlStyle &&
      other.backgroundColor == backgroundColor &&
      other.selectedColor == selectedColor &&
      other.selectedForegroundColor == selectedForegroundColor &&
      other.unselectedForegroundColor == unselectedForegroundColor &&
      other.selectedTextStyle == selectedTextStyle &&
      other.unselectedTextStyle == unselectedTextStyle &&
      other.height == height &&
      other.borderRadius == borderRadius &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    selectedColor,
    selectedForegroundColor,
    unselectedForegroundColor,
    selectedTextStyle,
    unselectedTextStyle,
    height,
    borderRadius,
    glass,
  );
}

/// Colors, text styles and sizes of [GlassAndroidTabBar] and [GlassAndroidTabScaffold].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidTabBarStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidTabBarStyle({
    this.backgroundColor,
    this.indicatorColor,
    this.selectedColor,
    this.unselectedColor,
    this.selectedLabelStyle,
    this.unselectedLabelStyle,
    this.iconSize,
    this.height,
    this.glass,
  });

  /// Fill of the glass bar.
  final Color? backgroundColor;

  /// Fill of the pill behind the selected tab.
  final Color? indicatorColor;

  /// Icon and label color of the selected tab.
  final Color? selectedColor;

  /// Icon and label color of the other tabs.
  final Color? unselectedColor;

  /// Label style of the selected tab.
  final TextStyle? selectedLabelStyle;

  /// Label style of the other tabs.
  final TextStyle? unselectedLabelStyle;

  /// Size of the tab icons.
  final double? iconSize;

  /// Height of the bar.
  final double? height;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidTabBarStyle copyWith({
    Color? backgroundColor,
    Color? indicatorColor,
    Color? selectedColor,
    Color? unselectedColor,
    TextStyle? selectedLabelStyle,
    TextStyle? unselectedLabelStyle,
    double? iconSize,
    double? height,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidTabBarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      indicatorColor: indicatorColor ?? this.indicatorColor,
      selectedColor: selectedColor ?? this.selectedColor,
      unselectedColor: unselectedColor ?? this.unselectedColor,
      selectedLabelStyle: selectedLabelStyle ?? this.selectedLabelStyle,
      unselectedLabelStyle: unselectedLabelStyle ?? this.unselectedLabelStyle,
      iconSize: iconSize ?? this.iconSize,
      height: height ?? this.height,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidTabBarStyle merge(GlassAndroidTabBarStyle? other) {
    if (other == null) return this;
    return GlassAndroidTabBarStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      indicatorColor: other.indicatorColor ?? indicatorColor,
      selectedColor: other.selectedColor ?? selectedColor,
      unselectedColor: other.unselectedColor ?? unselectedColor,
      selectedLabelStyle:
          selectedLabelStyle?.merge(other.selectedLabelStyle) ??
          other.selectedLabelStyle,
      unselectedLabelStyle:
          unselectedLabelStyle?.merge(other.unselectedLabelStyle) ??
          other.unselectedLabelStyle,
      iconSize: other.iconSize ?? iconSize,
      height: other.height ?? height,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidTabBarStyle &&
      other.backgroundColor == backgroundColor &&
      other.indicatorColor == indicatorColor &&
      other.selectedColor == selectedColor &&
      other.unselectedColor == unselectedColor &&
      other.selectedLabelStyle == selectedLabelStyle &&
      other.unselectedLabelStyle == unselectedLabelStyle &&
      other.iconSize == iconSize &&
      other.height == height &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    indicatorColor,
    selectedColor,
    unselectedColor,
    selectedLabelStyle,
    unselectedLabelStyle,
    iconSize,
    height,
    glass,
  );
}

/// Colors, text styles and sizes of [GlassAndroidSwitch].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidSwitchStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidSwitchStyle({
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.thumbColor,
  });

  /// Track color when the switch is on.
  final Color? activeTrackColor;

  /// Track color when the switch is off.
  final Color? inactiveTrackColor;

  /// Color of the knob.
  final Color? thumbColor;

  /// Returns a copy with the given fields replaced.
  GlassAndroidSwitchStyle copyWith({
    Color? activeTrackColor,
    Color? inactiveTrackColor,
    Color? thumbColor,
  }) {
    return GlassAndroidSwitchStyle(
      activeTrackColor: activeTrackColor ?? this.activeTrackColor,
      inactiveTrackColor: inactiveTrackColor ?? this.inactiveTrackColor,
      thumbColor: thumbColor ?? this.thumbColor,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidSwitchStyle merge(GlassAndroidSwitchStyle? other) {
    if (other == null) return this;
    return GlassAndroidSwitchStyle(
      activeTrackColor: other.activeTrackColor ?? activeTrackColor,
      inactiveTrackColor: other.inactiveTrackColor ?? inactiveTrackColor,
      thumbColor: other.thumbColor ?? thumbColor,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidSwitchStyle &&
      other.activeTrackColor == activeTrackColor &&
      other.inactiveTrackColor == inactiveTrackColor &&
      other.thumbColor == thumbColor;

  @override
  int get hashCode =>
      Object.hash(activeTrackColor, inactiveTrackColor, thumbColor);
}

/// Colors, text styles and sizes of [GlassAndroidSlider].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidSliderStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidSliderStyle({
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.thumbColor,
    this.trackHeight,
  });

  /// Color of the track before the knob.
  final Color? activeTrackColor;

  /// Color of the track after the knob.
  final Color? inactiveTrackColor;

  /// Color of the knob.
  final Color? thumbColor;

  /// Thickness of the track.
  final double? trackHeight;

  /// Returns a copy with the given fields replaced.
  GlassAndroidSliderStyle copyWith({
    Color? activeTrackColor,
    Color? inactiveTrackColor,
    Color? thumbColor,
    double? trackHeight,
  }) {
    return GlassAndroidSliderStyle(
      activeTrackColor: activeTrackColor ?? this.activeTrackColor,
      inactiveTrackColor: inactiveTrackColor ?? this.inactiveTrackColor,
      thumbColor: thumbColor ?? this.thumbColor,
      trackHeight: trackHeight ?? this.trackHeight,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidSliderStyle merge(GlassAndroidSliderStyle? other) {
    if (other == null) return this;
    return GlassAndroidSliderStyle(
      activeTrackColor: other.activeTrackColor ?? activeTrackColor,
      inactiveTrackColor: other.inactiveTrackColor ?? inactiveTrackColor,
      thumbColor: other.thumbColor ?? thumbColor,
      trackHeight: other.trackHeight ?? trackHeight,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidSliderStyle &&
      other.activeTrackColor == activeTrackColor &&
      other.inactiveTrackColor == inactiveTrackColor &&
      other.thumbColor == thumbColor &&
      other.trackHeight == trackHeight;

  @override
  int get hashCode => Object.hash(
    activeTrackColor,
    inactiveTrackColor,
    thumbColor,
    trackHeight,
  );
}

/// Colors, text styles and sizes of [GlassAndroidCheckbox] and [GlassAndroidRadio].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidCheckboxStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidCheckboxStyle({
    this.activeColor,
    this.checkColor,
    this.borderColor,
    this.size,
  });

  /// Fill when checked or selected.
  final Color? activeColor;

  /// Color of the check mark or the radio dot.
  final Color? checkColor;

  /// Border color when not checked.
  final Color? borderColor;

  /// Diameter of the control.
  final double? size;

  /// Returns a copy with the given fields replaced.
  GlassAndroidCheckboxStyle copyWith({
    Color? activeColor,
    Color? checkColor,
    Color? borderColor,
    double? size,
  }) {
    return GlassAndroidCheckboxStyle(
      activeColor: activeColor ?? this.activeColor,
      checkColor: checkColor ?? this.checkColor,
      borderColor: borderColor ?? this.borderColor,
      size: size ?? this.size,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidCheckboxStyle merge(GlassAndroidCheckboxStyle? other) {
    if (other == null) return this;
    return GlassAndroidCheckboxStyle(
      activeColor: other.activeColor ?? activeColor,
      checkColor: other.checkColor ?? checkColor,
      borderColor: other.borderColor ?? borderColor,
      size: other.size ?? size,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidCheckboxStyle &&
      other.activeColor == activeColor &&
      other.checkColor == checkColor &&
      other.borderColor == borderColor &&
      other.size == size;

  @override
  int get hashCode => Object.hash(activeColor, checkColor, borderColor, size);
}

/// Colors, text styles and sizes of [GlassAndroidStepper].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidStepperStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidStepperStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.disabledForegroundColor,
    this.pressedColor,
    this.separatorColor,
    this.iconSize,
    this.width,
    this.height,
    this.glass,
  });

  /// Fill of the glass.
  final Color? backgroundColor;

  /// Color of the minus and plus icons.
  final Color? foregroundColor;

  /// Icon color when the value is at its limit.
  final Color? disabledForegroundColor;

  /// Fill of the half being pressed.
  final Color? pressedColor;

  /// Color of the line between minus and plus.
  final Color? separatorColor;

  /// Size of the minus and plus icons.
  final double? iconSize;

  /// Width of the stepper.
  final double? width;

  /// Height of the stepper.
  final double? height;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidStepperStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? disabledForegroundColor,
    Color? pressedColor,
    Color? separatorColor,
    double? iconSize,
    double? width,
    double? height,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidStepperStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
      pressedColor: pressedColor ?? this.pressedColor,
      separatorColor: separatorColor ?? this.separatorColor,
      iconSize: iconSize ?? this.iconSize,
      width: width ?? this.width,
      height: height ?? this.height,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidStepperStyle merge(GlassAndroidStepperStyle? other) {
    if (other == null) return this;
    return GlassAndroidStepperStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      foregroundColor: other.foregroundColor ?? foregroundColor,
      disabledForegroundColor:
          other.disabledForegroundColor ?? disabledForegroundColor,
      pressedColor: other.pressedColor ?? pressedColor,
      separatorColor: other.separatorColor ?? separatorColor,
      iconSize: other.iconSize ?? iconSize,
      width: other.width ?? width,
      height: other.height ?? height,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidStepperStyle &&
      other.backgroundColor == backgroundColor &&
      other.foregroundColor == foregroundColor &&
      other.disabledForegroundColor == disabledForegroundColor &&
      other.pressedColor == pressedColor &&
      other.separatorColor == separatorColor &&
      other.iconSize == iconSize &&
      other.width == width &&
      other.height == height &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    disabledForegroundColor,
    pressedColor,
    separatorColor,
    iconSize,
    width,
    height,
    glass,
  );
}

/// Colors, text styles and sizes of [GlassAndroidTextField] and [GlassAndroidSearchBar].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidTextFieldStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidTextFieldStyle({
    this.backgroundColor,
    this.textStyle,
    this.placeholderStyle,
    this.iconColor,
    this.cursorColor,
    this.clearButtonColor,
    this.height,
    this.borderRadius,
    this.glass,
  });

  /// Fill of the field.
  final Color? backgroundColor;

  /// Style of the typed text.
  final TextStyle? textStyle;

  /// Style of the placeholder.
  final TextStyle? placeholderStyle;

  /// Color of the leading icon.
  final Color? iconColor;

  /// Color of the cursor.
  final Color? cursorColor;

  /// Color of the clear button of the search bar.
  final Color? clearButtonColor;

  /// Height of the field.
  final double? height;

  /// Corner radius. By default the field is a capsule.
  final double? borderRadius;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidTextFieldStyle copyWith({
    Color? backgroundColor,
    TextStyle? textStyle,
    TextStyle? placeholderStyle,
    Color? iconColor,
    Color? cursorColor,
    Color? clearButtonColor,
    double? height,
    double? borderRadius,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidTextFieldStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textStyle: textStyle ?? this.textStyle,
      placeholderStyle: placeholderStyle ?? this.placeholderStyle,
      iconColor: iconColor ?? this.iconColor,
      cursorColor: cursorColor ?? this.cursorColor,
      clearButtonColor: clearButtonColor ?? this.clearButtonColor,
      height: height ?? this.height,
      borderRadius: borderRadius ?? this.borderRadius,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidTextFieldStyle merge(GlassAndroidTextFieldStyle? other) {
    if (other == null) return this;
    return GlassAndroidTextFieldStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
      placeholderStyle:
          placeholderStyle?.merge(other.placeholderStyle) ??
          other.placeholderStyle,
      iconColor: other.iconColor ?? iconColor,
      cursorColor: other.cursorColor ?? cursorColor,
      clearButtonColor: other.clearButtonColor ?? clearButtonColor,
      height: other.height ?? height,
      borderRadius: other.borderRadius ?? borderRadius,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidTextFieldStyle &&
      other.backgroundColor == backgroundColor &&
      other.textStyle == textStyle &&
      other.placeholderStyle == placeholderStyle &&
      other.iconColor == iconColor &&
      other.cursorColor == cursorColor &&
      other.clearButtonColor == clearButtonColor &&
      other.height == height &&
      other.borderRadius == borderRadius &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    textStyle,
    placeholderStyle,
    iconColor,
    cursorColor,
    clearButtonColor,
    height,
    borderRadius,
    glass,
  );
}

/// Colors, text styles and sizes of [GlassAndroidProgressBar].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidProgressBarStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidProgressBarStyle({
    this.color,
    this.trackColor,
    this.height,
  });

  /// Color of the filled part.
  final Color? color;

  /// Color of the empty part.
  final Color? trackColor;

  /// Thickness of the bar.
  final double? height;

  /// Returns a copy with the given fields replaced.
  GlassAndroidProgressBarStyle copyWith({
    Color? color,
    Color? trackColor,
    double? height,
  }) {
    return GlassAndroidProgressBarStyle(
      color: color ?? this.color,
      trackColor: trackColor ?? this.trackColor,
      height: height ?? this.height,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidProgressBarStyle merge(GlassAndroidProgressBarStyle? other) {
    if (other == null) return this;
    return GlassAndroidProgressBarStyle(
      color: other.color ?? color,
      trackColor: other.trackColor ?? trackColor,
      height: other.height ?? height,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidProgressBarStyle &&
      other.color == color &&
      other.trackColor == trackColor &&
      other.height == height;

  @override
  int get hashCode => Object.hash(color, trackColor, height);
}

/// Colors, text styles and sizes of [GlassAndroidPageControl].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidPageControlStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidPageControlStyle({
    this.activeColor,
    this.inactiveColor,
    this.backgroundColor,
    this.glass,
  });

  /// Color of the current page dot.
  final Color? activeColor;

  /// Color of the other dots.
  final Color? inactiveColor;

  /// Fill of the glass behind the dots.
  final Color? backgroundColor;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidPageControlStyle copyWith({
    Color? activeColor,
    Color? inactiveColor,
    Color? backgroundColor,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidPageControlStyle(
      activeColor: activeColor ?? this.activeColor,
      inactiveColor: inactiveColor ?? this.inactiveColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidPageControlStyle merge(GlassAndroidPageControlStyle? other) {
    if (other == null) return this;
    return GlassAndroidPageControlStyle(
      activeColor: other.activeColor ?? activeColor,
      inactiveColor: other.inactiveColor ?? inactiveColor,
      backgroundColor: other.backgroundColor ?? backgroundColor,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidPageControlStyle &&
      other.activeColor == activeColor &&
      other.inactiveColor == inactiveColor &&
      other.backgroundColor == backgroundColor &&
      other.glass == glass;

  @override
  int get hashCode =>
      Object.hash(activeColor, inactiveColor, backgroundColor, glass);
}

/// Colors, text styles and sizes of [GlassAndroidBadge].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidBadgeStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidBadgeStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.textStyle,
  });

  /// Fill of the badge.
  final Color? backgroundColor;

  /// Color of the count.
  final Color? foregroundColor;

  /// Style of the count.
  final TextStyle? textStyle;

  /// Returns a copy with the given fields replaced.
  GlassAndroidBadgeStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    TextStyle? textStyle,
  }) {
    return GlassAndroidBadgeStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      textStyle: textStyle ?? this.textStyle,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidBadgeStyle merge(GlassAndroidBadgeStyle? other) {
    if (other == null) return this;
    return GlassAndroidBadgeStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      foregroundColor: other.foregroundColor ?? foregroundColor,
      textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidBadgeStyle &&
      other.backgroundColor == backgroundColor &&
      other.foregroundColor == foregroundColor &&
      other.textStyle == textStyle;

  @override
  int get hashCode => Object.hash(backgroundColor, foregroundColor, textStyle);
}

/// Colors, text styles and sizes of [GlassAndroidListSection], [GlassAndroidListTile] and [GlassAndroidDisclosureTile].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidListStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidListStyle({
    this.backgroundColor,
    this.pressedColor,
    this.separatorColor,
    this.chevronColor,
    this.destructiveColor,
    this.titleStyle,
    this.subtitleStyle,
    this.additionalInfoStyle,
    this.headerStyle,
    this.footerStyle,
    this.borderRadius,
    this.glass,
  });

  /// Fill of the section card.
  final Color? backgroundColor;

  /// Fill of a row while pressed.
  final Color? pressedColor;

  /// Color of the lines between rows.
  final Color? separatorColor;

  /// Color of the chevron and the disclosure arrow.
  final Color? chevronColor;

  /// Title color of destructive rows.
  final Color? destructiveColor;

  /// Style of the row titles.
  final TextStyle? titleStyle;

  /// Style of the row subtitles.
  final TextStyle? subtitleStyle;

  /// Style of the trailing info text.
  final TextStyle? additionalInfoStyle;

  /// Style of the section header.
  final TextStyle? headerStyle;

  /// Style of the section footer.
  final TextStyle? footerStyle;

  /// Corner radius of the section card.
  final double? borderRadius;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidListStyle copyWith({
    Color? backgroundColor,
    Color? pressedColor,
    Color? separatorColor,
    Color? chevronColor,
    Color? destructiveColor,
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    TextStyle? additionalInfoStyle,
    TextStyle? headerStyle,
    TextStyle? footerStyle,
    double? borderRadius,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidListStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      pressedColor: pressedColor ?? this.pressedColor,
      separatorColor: separatorColor ?? this.separatorColor,
      chevronColor: chevronColor ?? this.chevronColor,
      destructiveColor: destructiveColor ?? this.destructiveColor,
      titleStyle: titleStyle ?? this.titleStyle,
      subtitleStyle: subtitleStyle ?? this.subtitleStyle,
      additionalInfoStyle: additionalInfoStyle ?? this.additionalInfoStyle,
      headerStyle: headerStyle ?? this.headerStyle,
      footerStyle: footerStyle ?? this.footerStyle,
      borderRadius: borderRadius ?? this.borderRadius,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidListStyle merge(GlassAndroidListStyle? other) {
    if (other == null) return this;
    return GlassAndroidListStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      pressedColor: other.pressedColor ?? pressedColor,
      separatorColor: other.separatorColor ?? separatorColor,
      chevronColor: other.chevronColor ?? chevronColor,
      destructiveColor: other.destructiveColor ?? destructiveColor,
      titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
      subtitleStyle:
          subtitleStyle?.merge(other.subtitleStyle) ?? other.subtitleStyle,
      additionalInfoStyle:
          additionalInfoStyle?.merge(other.additionalInfoStyle) ??
          other.additionalInfoStyle,
      headerStyle: headerStyle?.merge(other.headerStyle) ?? other.headerStyle,
      footerStyle: footerStyle?.merge(other.footerStyle) ?? other.footerStyle,
      borderRadius: other.borderRadius ?? borderRadius,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidListStyle &&
      other.backgroundColor == backgroundColor &&
      other.pressedColor == pressedColor &&
      other.separatorColor == separatorColor &&
      other.chevronColor == chevronColor &&
      other.destructiveColor == destructiveColor &&
      other.titleStyle == titleStyle &&
      other.subtitleStyle == subtitleStyle &&
      other.additionalInfoStyle == additionalInfoStyle &&
      other.headerStyle == headerStyle &&
      other.footerStyle == footerStyle &&
      other.borderRadius == borderRadius &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    pressedColor,
    separatorColor,
    chevronColor,
    destructiveColor,
    titleStyle,
    subtitleStyle,
    additionalInfoStyle,
    headerStyle,
    footerStyle,
    borderRadius,
    glass,
  );
}

/// Colors, text styles and sizes of [GlassAndroidNavigationBar] and [GlassAndroidScaffold].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidNavigationBarStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidNavigationBarStyle({
    this.backgroundColor,
    this.titleStyle,
    this.largeTitleStyle,
    this.glass,
  });

  /// Page and bar background.
  final Color? backgroundColor;

  /// Style of the small centered title.
  final TextStyle? titleStyle;

  /// Style of the large title above the content.
  final TextStyle? largeTitleStyle;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidNavigationBarStyle copyWith({
    Color? backgroundColor,
    TextStyle? titleStyle,
    TextStyle? largeTitleStyle,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidNavigationBarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      titleStyle: titleStyle ?? this.titleStyle,
      largeTitleStyle: largeTitleStyle ?? this.largeTitleStyle,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidNavigationBarStyle merge(GlassAndroidNavigationBarStyle? other) {
    if (other == null) return this;
    return GlassAndroidNavigationBarStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
      largeTitleStyle:
          largeTitleStyle?.merge(other.largeTitleStyle) ??
          other.largeTitleStyle,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidNavigationBarStyle &&
      other.backgroundColor == backgroundColor &&
      other.titleStyle == titleStyle &&
      other.largeTitleStyle == largeTitleStyle &&
      other.glass == glass;

  @override
  int get hashCode =>
      Object.hash(backgroundColor, titleStyle, largeTitleStyle, glass);
}

/// Colors, text styles and sizes of [GlassAndroidPopupMenu], [GlassAndroidContextMenu] and [GlassAndroidMenuPanel].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidMenuStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidMenuStyle({
    this.backgroundColor,
    this.highlightColor,
    this.separatorColor,
    this.foregroundColor,
    this.destructiveColor,
    this.textStyle,
    this.subtitleStyle,
    this.headerStyle,
    this.borderRadius,
    this.glass,
  });

  /// Fill of the glass panel.
  final Color? backgroundColor;

  /// Fill of the item under the finger.
  final Color? highlightColor;

  /// Color of dividers.
  final Color? separatorColor;

  /// Color of item labels and icons.
  final Color? foregroundColor;

  /// Color of destructive items.
  final Color? destructiveColor;

  /// Style of item labels.
  final TextStyle? textStyle;

  /// Style of item subtitles.
  final TextStyle? subtitleStyle;

  /// Style of section headers.
  final TextStyle? headerStyle;

  /// Corner radius of the panel.
  final double? borderRadius;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidMenuStyle copyWith({
    Color? backgroundColor,
    Color? highlightColor,
    Color? separatorColor,
    Color? foregroundColor,
    Color? destructiveColor,
    TextStyle? textStyle,
    TextStyle? subtitleStyle,
    TextStyle? headerStyle,
    double? borderRadius,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidMenuStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      highlightColor: highlightColor ?? this.highlightColor,
      separatorColor: separatorColor ?? this.separatorColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      destructiveColor: destructiveColor ?? this.destructiveColor,
      textStyle: textStyle ?? this.textStyle,
      subtitleStyle: subtitleStyle ?? this.subtitleStyle,
      headerStyle: headerStyle ?? this.headerStyle,
      borderRadius: borderRadius ?? this.borderRadius,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidMenuStyle merge(GlassAndroidMenuStyle? other) {
    if (other == null) return this;
    return GlassAndroidMenuStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      highlightColor: other.highlightColor ?? highlightColor,
      separatorColor: other.separatorColor ?? separatorColor,
      foregroundColor: other.foregroundColor ?? foregroundColor,
      destructiveColor: other.destructiveColor ?? destructiveColor,
      textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
      subtitleStyle:
          subtitleStyle?.merge(other.subtitleStyle) ?? other.subtitleStyle,
      headerStyle: headerStyle?.merge(other.headerStyle) ?? other.headerStyle,
      borderRadius: other.borderRadius ?? borderRadius,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidMenuStyle &&
      other.backgroundColor == backgroundColor &&
      other.highlightColor == highlightColor &&
      other.separatorColor == separatorColor &&
      other.foregroundColor == foregroundColor &&
      other.destructiveColor == destructiveColor &&
      other.textStyle == textStyle &&
      other.subtitleStyle == subtitleStyle &&
      other.headerStyle == headerStyle &&
      other.borderRadius == borderRadius &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    highlightColor,
    separatorColor,
    foregroundColor,
    destructiveColor,
    textStyle,
    subtitleStyle,
    headerStyle,
    borderRadius,
    glass,
  );
}

/// Colors, text styles and sizes of alerts ([showGlassAndroidAlert]) and action sheets ([showGlassAndroidActionSheet]).
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidDialogStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidDialogStyle({
    this.backgroundColor,
    this.barrierColor,
    this.titleStyle,
    this.messageStyle,
    this.actionColor,
    this.defaultActionColor,
    this.destructiveActionColor,
    this.cancelActionColor,
    this.actionTextStyle,
    this.borderRadius,
    this.glass,
  });

  /// Fill of the glass panel.
  final Color? backgroundColor;

  /// Color drawn over the page behind the dialog.
  final Color? barrierColor;

  /// Style of the title.
  final TextStyle? titleStyle;

  /// Style of the message.
  final TextStyle? messageStyle;

  /// Label color of normal actions.
  final Color? actionColor;

  /// Label and tint color of the default action.
  final Color? defaultActionColor;

  /// Label color of destructive actions.
  final Color? destructiveActionColor;

  /// Label color of the cancel action of an action sheet.
  final Color? cancelActionColor;

  /// Style of the action labels.
  final TextStyle? actionTextStyle;

  /// Corner radius of the panel.
  final double? borderRadius;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidDialogStyle copyWith({
    Color? backgroundColor,
    Color? barrierColor,
    TextStyle? titleStyle,
    TextStyle? messageStyle,
    Color? actionColor,
    Color? defaultActionColor,
    Color? destructiveActionColor,
    Color? cancelActionColor,
    TextStyle? actionTextStyle,
    double? borderRadius,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidDialogStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      barrierColor: barrierColor ?? this.barrierColor,
      titleStyle: titleStyle ?? this.titleStyle,
      messageStyle: messageStyle ?? this.messageStyle,
      actionColor: actionColor ?? this.actionColor,
      defaultActionColor: defaultActionColor ?? this.defaultActionColor,
      destructiveActionColor:
          destructiveActionColor ?? this.destructiveActionColor,
      cancelActionColor: cancelActionColor ?? this.cancelActionColor,
      actionTextStyle: actionTextStyle ?? this.actionTextStyle,
      borderRadius: borderRadius ?? this.borderRadius,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidDialogStyle merge(GlassAndroidDialogStyle? other) {
    if (other == null) return this;
    return GlassAndroidDialogStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      barrierColor: other.barrierColor ?? barrierColor,
      titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
      messageStyle:
          messageStyle?.merge(other.messageStyle) ?? other.messageStyle,
      actionColor: other.actionColor ?? actionColor,
      defaultActionColor: other.defaultActionColor ?? defaultActionColor,
      destructiveActionColor:
          other.destructiveActionColor ?? destructiveActionColor,
      cancelActionColor: other.cancelActionColor ?? cancelActionColor,
      actionTextStyle:
          actionTextStyle?.merge(other.actionTextStyle) ??
          other.actionTextStyle,
      borderRadius: other.borderRadius ?? borderRadius,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidDialogStyle &&
      other.backgroundColor == backgroundColor &&
      other.barrierColor == barrierColor &&
      other.titleStyle == titleStyle &&
      other.messageStyle == messageStyle &&
      other.actionColor == actionColor &&
      other.defaultActionColor == defaultActionColor &&
      other.destructiveActionColor == destructiveActionColor &&
      other.cancelActionColor == cancelActionColor &&
      other.actionTextStyle == actionTextStyle &&
      other.borderRadius == borderRadius &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    barrierColor,
    titleStyle,
    messageStyle,
    actionColor,
    defaultActionColor,
    destructiveActionColor,
    cancelActionColor,
    actionTextStyle,
    borderRadius,
    glass,
  );
}

/// Colors, text styles and sizes of bottom sheets ([showGlassAndroidSheet]) and pickers.
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidSheetStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidSheetStyle({
    this.backgroundColor,
    this.barrierColor,
    this.grabberColor,
    this.borderRadius,
    this.glass,
  });

  /// Fill of the glass sheet.
  final Color? backgroundColor;

  /// Color drawn over the page when the sheet is fully open.
  final Color? barrierColor;

  /// Color of the grabber at the top.
  final Color? grabberColor;

  /// Corner radius of the sheet.
  final double? borderRadius;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidSheetStyle copyWith({
    Color? backgroundColor,
    Color? barrierColor,
    Color? grabberColor,
    double? borderRadius,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidSheetStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      barrierColor: barrierColor ?? this.barrierColor,
      grabberColor: grabberColor ?? this.grabberColor,
      borderRadius: borderRadius ?? this.borderRadius,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidSheetStyle merge(GlassAndroidSheetStyle? other) {
    if (other == null) return this;
    return GlassAndroidSheetStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      barrierColor: other.barrierColor ?? barrierColor,
      grabberColor: other.grabberColor ?? grabberColor,
      borderRadius: other.borderRadius ?? borderRadius,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidSheetStyle &&
      other.backgroundColor == backgroundColor &&
      other.barrierColor == barrierColor &&
      other.grabberColor == grabberColor &&
      other.borderRadius == borderRadius &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    barrierColor,
    grabberColor,
    borderRadius,
    glass,
  );
}

/// Colors, text styles and sizes of [showGlassAndroidToast] and [showGlassAndroidLoading].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidToastStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidToastStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.textStyle,
    this.height,
    this.glass,
  });

  /// Fill of the glass.
  final Color? backgroundColor;

  /// Color of the message, the icon and the loading spinner.
  final Color? foregroundColor;

  /// Style of the message.
  final TextStyle? textStyle;

  /// Height of the toast.
  final double? height;

  /// The Liquid Glass look (bevel, refraction, frost, shadow...) of the surface. `backgroundColor` still wins for the tint.
  final LiquidGlassSettings? glass;

  /// Returns a copy with the given fields replaced.
  GlassAndroidToastStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    TextStyle? textStyle,
    double? height,
    LiquidGlassSettings? glass,
  }) {
    return GlassAndroidToastStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      textStyle: textStyle ?? this.textStyle,
      height: height ?? this.height,
      glass: glass ?? this.glass,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidToastStyle merge(GlassAndroidToastStyle? other) {
    if (other == null) return this;
    return GlassAndroidToastStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      foregroundColor: other.foregroundColor ?? foregroundColor,
      textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
      height: other.height ?? height,
      glass: other.glass ?? glass,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidToastStyle &&
      other.backgroundColor == backgroundColor &&
      other.foregroundColor == foregroundColor &&
      other.textStyle == textStyle &&
      other.height == height &&
      other.glass == glass;

  @override
  int get hashCode =>
      Object.hash(backgroundColor, foregroundColor, textStyle, height, glass);
}

/// Colors, text styles and sizes of [showGlassAndroidPicker] and [showGlassAndroidDatePicker].
///
/// Every field is optional: `null` keeps the default. Set it for one widget
/// with the widget's `style:`, or for the whole app with
/// [GlassAndroidThemeData]. The widget's own style wins over the theme.
@immutable
class GlassAndroidPickerStyle {
  /// Creates a style. Fields left `null` keep the default.
  const GlassAndroidPickerStyle({
    this.titleStyle,
    this.itemTextStyle,
    this.confirmColor,
    this.cancelColor,
  });

  /// Style of the title.
  final TextStyle? titleStyle;

  /// Style of the wheel items.
  final TextStyle? itemTextStyle;

  /// Color of the done button.
  final Color? confirmColor;

  /// Color of the close button.
  final Color? cancelColor;

  /// Returns a copy with the given fields replaced.
  GlassAndroidPickerStyle copyWith({
    TextStyle? titleStyle,
    TextStyle? itemTextStyle,
    Color? confirmColor,
    Color? cancelColor,
  }) {
    return GlassAndroidPickerStyle(
      titleStyle: titleStyle ?? this.titleStyle,
      itemTextStyle: itemTextStyle ?? this.itemTextStyle,
      confirmColor: confirmColor ?? this.confirmColor,
      cancelColor: cancelColor ?? this.cancelColor,
    );
  }

  /// Returns this style with every non-null field of [other] on top.
  GlassAndroidPickerStyle merge(GlassAndroidPickerStyle? other) {
    if (other == null) return this;
    return GlassAndroidPickerStyle(
      titleStyle: titleStyle?.merge(other.titleStyle) ?? other.titleStyle,
      itemTextStyle:
          itemTextStyle?.merge(other.itemTextStyle) ?? other.itemTextStyle,
      confirmColor: other.confirmColor ?? confirmColor,
      cancelColor: other.cancelColor ?? cancelColor,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidPickerStyle &&
      other.titleStyle == titleStyle &&
      other.itemTextStyle == itemTextStyle &&
      other.confirmColor == confirmColor &&
      other.cancelColor == cancelColor;

  @override
  int get hashCode =>
      Object.hash(titleStyle, itemTextStyle, confirmColor, cancelColor);
}
