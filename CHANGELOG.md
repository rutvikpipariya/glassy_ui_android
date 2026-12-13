## 0.1.1

* Icons are customizable too: `GlassAndroidThemeData.icons` takes a
  `GlassAndroidIcons` with the back, disclosure, checkmark, stepper, search,
  clear and close icons, so every built-in icon can follow your icon set.
  Defaults are unchanged.

## 0.1.0

First release: Liquid Glass components for Android, the companion of
`glassy_ui_ios`.

* Buttons, segmented control, tab bar, switch, slider, stepper, checkbox,
  radio, text field, search bar, progress bar, page control, badge, lists,
  swipe actions, scaffold with a large title, navigation bar, toolbar, popup
  and context menus, alerts, action sheets, bottom sheets, pickers, toasts
  and a loading overlay.
* Full customization: `GlassAndroidTheme` sets brightness, accent color,
  palettes, font, glass and one style per component for the whole app, and
  every widget takes its own `style:` that wins over the theme.
* Every class and function starts with `GlassAndroid`, so the package can be
  imported next to `glassy_ui_ios` in the same file.
* Same requirements as `glassy_ui_ios` and `base_widget_flutter`: Flutter
  3.47+, Dart 3.13+, `cupertino_ui ^1.1.7`.
* The shader loads itself; calling `LiquidGlassShader.load()` is optional.
  Without shader support, the glass falls back to a tinted blur.
