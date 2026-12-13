import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_icons.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';

/// The colors every glassy_ui_android widget is drawn with.
///
/// Start from [GlassAndroidPalette.light] or [GlassAndroidPalette.dark] and
/// change what you need with [copyWith], then pass it to
/// [GlassAndroidThemeData.lightPalette] or [GlassAndroidThemeData.darkPalette].
@immutable
class GlassAndroidPalette {
  /// Creates a palette. Prefer [light] or [dark] with [copyWith].
  const GlassAndroidPalette({
    required this.brightness,
    required this.label,
    required this.secondaryLabel,
    required this.tertiaryLabel,
    required this.fill,
    required this.selectedFill,
    required this.background,
    required this.groupedBackground,
    required this.surface,
    required this.separator,
    required this.thumb,
    required this.accent,
    required this.success,
    required this.destructive,
    required this.warning,
  });

  /// The default light palette.
  static const light = GlassAndroidPalette(
    brightness: .light,
    label: Color(0xFF000000),
    secondaryLabel: Color(0x993C3C43),
    tertiaryLabel: Color(0x4D3C3C43),
    fill: Color(0x29787880),
    selectedFill: Color(0x1F000000),
    background: Color(0xFFF2F2F7),
    groupedBackground: Color(0xFFF2F2F7),
    surface: Color(0xFFFFFFFF),
    separator: Color(0x4A3C3C43),
    thumb: Color(0xFFFFFFFF),
    accent: Color(0xFF0088FF),
    success: Color(0xFF34C759),
    destructive: Color(0xFFFF383C),
    warning: Color(0xFFFF8D28),
  );

  /// The default dark palette.
  static const dark = GlassAndroidPalette(
    brightness: .dark,
    label: Color(0xFFFFFFFF),
    secondaryLabel: Color(0x99EBEBF5),
    tertiaryLabel: Color(0x4DEBEBF5),
    fill: Color(0x5C787880),
    selectedFill: Color(0x2EFFFFFF),
    background: Color(0xFF000000),
    groupedBackground: Color(0xFF000000),
    surface: Color(0xFF1C1C1E),
    separator: Color(0x99545458),
    thumb: Color(0xFF636366),
    accent: Color(0xFF0091FF),
    success: Color(0xFF30D158),
    destructive: Color(0xFFFF4245),
    warning: Color(0xFFFF9230),
  );

  /// Whether this palette is for light or dark mode.
  final Brightness brightness;

  /// Main text and icon color.
  final Color label;

  /// Secondary text, placeholders and footnotes.
  final Color secondaryLabel;

  /// Disabled text and icons, chevrons and unchecked borders.
  final Color tertiaryLabel;

  /// Empty tracks (switch off, slider, progress) and pressed rows.
  final Color fill;

  /// The pill behind a selected segment, tab or menu item.
  final Color selectedFill;

  /// Page background of [GlassAndroidScaffold].
  final Color background;

  /// Background behind grouped lists.
  final Color groupedBackground;

  /// Cards such as list sections.
  final Color surface;

  /// Lines between rows.
  final Color separator;

  /// Knob color of the dark-mode controls.
  final Color thumb;

  /// Tint of prominent buttons, selected tabs, sliders, checkboxes, cursors.
  final Color accent;

  /// Switch track when on.
  final Color success;

  /// Destructive actions and badges.
  final Color destructive;

  /// Warnings.
  final Color warning;

  /// Returns a copy with the given colors replaced.
  GlassAndroidPalette copyWith({
    Brightness? brightness,
    Color? label,
    Color? secondaryLabel,
    Color? tertiaryLabel,
    Color? fill,
    Color? selectedFill,
    Color? background,
    Color? groupedBackground,
    Color? surface,
    Color? separator,
    Color? thumb,
    Color? accent,
    Color? success,
    Color? destructive,
    Color? warning,
  }) {
    return GlassAndroidPalette(
      brightness: brightness ?? this.brightness,
      label: label ?? this.label,
      secondaryLabel: secondaryLabel ?? this.secondaryLabel,
      tertiaryLabel: tertiaryLabel ?? this.tertiaryLabel,
      fill: fill ?? this.fill,
      selectedFill: selectedFill ?? this.selectedFill,
      background: background ?? this.background,
      groupedBackground: groupedBackground ?? this.groupedBackground,
      surface: surface ?? this.surface,
      separator: separator ?? this.separator,
      thumb: thumb ?? this.thumb,
      accent: accent ?? this.accent,
      success: success ?? this.success,
      destructive: destructive ?? this.destructive,
      warning: warning ?? this.warning,
    );
  }

  /// The palette for [context]: the theme's palette for the current
  /// brightness, with [GlassAndroidThemeData.accentColor] applied.
  static GlassAndroidPalette of(BuildContext context) {
    final data = GlassAndroidTheme.of(context);
    final palette = GlassAndroidTheme.brightnessOf(context) == .dark
        ? data.darkPalette ?? dark
        : data.lightPalette ?? light;
    final accent = data.accentColor;
    return accent == null ? palette : palette.copyWith(accent: accent);
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidPalette &&
      other.brightness == brightness &&
      other.label == label &&
      other.secondaryLabel == secondaryLabel &&
      other.tertiaryLabel == tertiaryLabel &&
      other.fill == fill &&
      other.selectedFill == selectedFill &&
      other.background == background &&
      other.groupedBackground == groupedBackground &&
      other.surface == surface &&
      other.separator == separator &&
      other.thumb == thumb &&
      other.accent == accent &&
      other.success == success &&
      other.destructive == destructive &&
      other.warning == warning;

  @override
  int get hashCode => Object.hash(
    brightness,
    label,
    secondaryLabel,
    tertiaryLabel,
    fill,
    selectedFill,
    background,
    groupedBackground,
    surface,
    separator,
    thumb,
    accent,
    success,
    destructive,
    warning,
  );
}

/// App-wide look of every glassy_ui_android widget: brightness, colors,
/// font, glass and one style per component.
///
/// ```dart
/// MaterialApp(
///   builder: (context, child) => GlassAndroidTheme(
///     data: const GlassAndroidThemeData(
///       accentColor: Color(0xFF7C4DFF),
///       textStyle: TextStyle(fontFamily: 'Inter'),
///       segmentedControl: GlassAndroidSegmentedControlStyle(
///         selectedColor: Color(0xFF7C4DFF),
///         selectedForegroundColor: Color(0xFFFFFFFF),
///       ),
///     ),
///     child: child!,
///   ),
/// )
/// ```
@immutable
class GlassAndroidThemeData {
  /// Creates a theme. Everything is optional.
  const GlassAndroidThemeData({
    this.brightness,
    this.accentColor,
    this.lightPalette,
    this.darkPalette,
    this.textStyle,
    this.glass,
    this.panelGlass,
    this.button,
    this.iconButton,
    this.segmentedControl,
    this.tabBar,
    this.switchStyle,
    this.slider,
    this.checkbox,
    this.stepper,
    this.textField,
    this.progressBar,
    this.pageControl,
    this.badge,
    this.list,
    this.navigationBar,
    this.menu,
    this.dialog,
    this.sheet,
    this.toast,
    this.picker,
    this.icons = const GlassAndroidIcons(),
  });

  /// Forces light or dark. `null` follows the app's theme.
  final Brightness? brightness;

  /// Accent color in light and dark mode, a shortcut for
  /// [GlassAndroidPalette.accent].
  final Color? accentColor;

  /// Colors in light mode. Defaults to [GlassAndroidPalette.light].
  final GlassAndroidPalette? lightPalette;

  /// Colors in dark mode. Defaults to [GlassAndroidPalette.dark].
  final GlassAndroidPalette? darkPalette;

  /// Base text style of every widget, for example a font family.
  final TextStyle? textStyle;

  /// Glass of buttons, controls, fields and bars.
  final LiquidGlassSettings? glass;

  /// Glass of menus, alerts, action sheets, sheets and toasts.
  final LiquidGlassSettings? panelGlass;

  /// Default style of text and label buttons.
  final GlassAndroidButtonStyle? button;

  /// Default style of icon buttons, button groups and the back button.
  final GlassAndroidButtonStyle? iconButton;

  /// Default style of segmented controls.
  final GlassAndroidSegmentedControlStyle? segmentedControl;

  /// Default style of tab bars.
  final GlassAndroidTabBarStyle? tabBar;

  /// Default style of switches.
  final GlassAndroidSwitchStyle? switchStyle;

  /// Default style of sliders.
  final GlassAndroidSliderStyle? slider;

  /// Default style of checkboxes and radios.
  final GlassAndroidCheckboxStyle? checkbox;

  /// Default style of steppers.
  final GlassAndroidStepperStyle? stepper;

  /// Default style of text fields and search bars.
  final GlassAndroidTextFieldStyle? textField;

  /// Default style of progress bars.
  final GlassAndroidProgressBarStyle? progressBar;

  /// Default style of page controls.
  final GlassAndroidPageControlStyle? pageControl;

  /// Default style of badges.
  final GlassAndroidBadgeStyle? badge;

  /// Default style of list sections and tiles.
  final GlassAndroidListStyle? list;

  /// Default style of navigation bars and scaffolds.
  final GlassAndroidNavigationBarStyle? navigationBar;

  /// Default style of popup and context menus.
  final GlassAndroidMenuStyle? menu;

  /// Default style of alerts and action sheets.
  final GlassAndroidDialogStyle? dialog;

  /// Default style of bottom sheets.
  final GlassAndroidSheetStyle? sheet;

  /// Default style of toasts and the loading overlay.
  final GlassAndroidToastStyle? toast;

  /// Default style of pickers.
  final GlassAndroidPickerStyle? picker;

  /// The icons widgets draw themselves: chevrons, checkmarks, stepper and
  /// search icons.
  final GlassAndroidIcons icons;

  /// Returns a copy with the given fields replaced.
  GlassAndroidThemeData copyWith({
    Brightness? brightness,
    Color? accentColor,
    GlassAndroidPalette? lightPalette,
    GlassAndroidPalette? darkPalette,
    TextStyle? textStyle,
    LiquidGlassSettings? glass,
    LiquidGlassSettings? panelGlass,
    GlassAndroidButtonStyle? button,
    GlassAndroidButtonStyle? iconButton,
    GlassAndroidSegmentedControlStyle? segmentedControl,
    GlassAndroidTabBarStyle? tabBar,
    GlassAndroidSwitchStyle? switchStyle,
    GlassAndroidSliderStyle? slider,
    GlassAndroidCheckboxStyle? checkbox,
    GlassAndroidStepperStyle? stepper,
    GlassAndroidTextFieldStyle? textField,
    GlassAndroidProgressBarStyle? progressBar,
    GlassAndroidPageControlStyle? pageControl,
    GlassAndroidBadgeStyle? badge,
    GlassAndroidListStyle? list,
    GlassAndroidNavigationBarStyle? navigationBar,
    GlassAndroidMenuStyle? menu,
    GlassAndroidDialogStyle? dialog,
    GlassAndroidSheetStyle? sheet,
    GlassAndroidToastStyle? toast,
    GlassAndroidPickerStyle? picker,
    GlassAndroidIcons? icons,
  }) {
    return GlassAndroidThemeData(
      brightness: brightness ?? this.brightness,
      accentColor: accentColor ?? this.accentColor,
      lightPalette: lightPalette ?? this.lightPalette,
      darkPalette: darkPalette ?? this.darkPalette,
      textStyle: textStyle ?? this.textStyle,
      glass: glass ?? this.glass,
      panelGlass: panelGlass ?? this.panelGlass,
      button: button ?? this.button,
      iconButton: iconButton ?? this.iconButton,
      segmentedControl: segmentedControl ?? this.segmentedControl,
      tabBar: tabBar ?? this.tabBar,
      switchStyle: switchStyle ?? this.switchStyle,
      slider: slider ?? this.slider,
      checkbox: checkbox ?? this.checkbox,
      stepper: stepper ?? this.stepper,
      textField: textField ?? this.textField,
      progressBar: progressBar ?? this.progressBar,
      pageControl: pageControl ?? this.pageControl,
      badge: badge ?? this.badge,
      list: list ?? this.list,
      navigationBar: navigationBar ?? this.navigationBar,
      menu: menu ?? this.menu,
      dialog: dialog ?? this.dialog,
      sheet: sheet ?? this.sheet,
      toast: toast ?? this.toast,
      picker: picker ?? this.picker,
      icons: icons ?? this.icons,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidThemeData &&
      other.brightness == brightness &&
      other.accentColor == accentColor &&
      other.lightPalette == lightPalette &&
      other.darkPalette == darkPalette &&
      other.textStyle == textStyle &&
      other.glass == glass &&
      other.panelGlass == panelGlass &&
      other.button == button &&
      other.iconButton == iconButton &&
      other.segmentedControl == segmentedControl &&
      other.tabBar == tabBar &&
      other.switchStyle == switchStyle &&
      other.slider == slider &&
      other.checkbox == checkbox &&
      other.stepper == stepper &&
      other.textField == textField &&
      other.progressBar == progressBar &&
      other.pageControl == pageControl &&
      other.badge == badge &&
      other.list == list &&
      other.navigationBar == navigationBar &&
      other.menu == menu &&
      other.dialog == dialog &&
      other.sheet == sheet &&
      other.toast == toast &&
      other.picker == picker &&
      other.icons == icons;

  @override
  int get hashCode => Object.hashAll([
    brightness,
    accentColor,
    lightPalette,
    darkPalette,
    textStyle,
    glass,
    panelGlass,
    button,
    iconButton,
    segmentedControl,
    tabBar,
    switchStyle,
    slider,
    checkbox,
    stepper,
    textField,
    progressBar,
    pageControl,
    badge,
    list,
    navigationBar,
    menu,
    dialog,
    sheet,
    toast,
    picker,
    icons,
  ]);
}

/// Sets the [GlassAndroidThemeData] of every glassy_ui_android widget below.
///
/// Put it in `MaterialApp.builder` (or `CupertinoApp.builder`) so dialogs,
/// sheets, menus and toasts get it too:
///
/// ```dart
/// MaterialApp(
///   builder: (context, child) => GlassAndroidTheme(
///     data: const GlassAndroidThemeData(accentColor: Color(0xFF7C4DFF)),
///     child: child!,
///   ),
///   home: const HomePage(),
/// )
/// ```
///
/// To change part of the theme for one subtree, nest another one with
/// `GlassAndroidTheme.of(context).copyWith(...)`.
class GlassAndroidTheme extends InheritedWidget {
  /// Creates a theme for [child].
  const GlassAndroidTheme({
    super.key,
    this.data = const GlassAndroidThemeData(),
    required super.child,
  });

  /// The theme.
  final GlassAndroidThemeData data;

  /// The nearest theme, or the default theme when there is none.
  static GlassAndroidThemeData of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GlassAndroidTheme>()?.data ??
      const GlassAndroidThemeData();

  /// Light or dark for [context]: [GlassAndroidThemeData.brightness], else
  /// the app's theme, else the platform.
  static Brightness brightnessOf(BuildContext context) =>
      of(context).brightness ??
      CupertinoTheme.maybeBrightnessOf(context) ??
      MediaQuery.maybePlatformBrightnessOf(context) ??
      .light;

  @override
  bool updateShouldNotify(GlassAndroidTheme oldWidget) =>
      data != oldWidget.data;
}
