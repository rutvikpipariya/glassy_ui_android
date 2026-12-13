# Contributing

Thanks for helping improve glassy_ui_android! Bug reports, style requests and
pull requests are all welcome.

## Setup

```sh
git clone https://github.com/rutvikpipariya/glassy_ui_android.git
cd glassy_ui_android/example
flutter run   # Android emulator or device
```

## Project layout

| Path | Contents |
| --- | --- |
| `lib/src/liquid_glass/` | `LiquidGlass` render object and `LiquidGlassSettings` |
| `lib/src/theme/` | `GlassAndroidTheme`, `GlassAndroidPalette` and the style classes |
| `lib/src/<group>/` | The widgets: buttons, controls, lists, menus, navigation, overlays |
| `shaders/liquid_glass.frag` | The refraction shader |
| `example/` | Demo app with every component and a live Customize screen |

## Rules that keep the package family in sync

* Every public name starts with `GlassAndroid` (or `showGlassAndroid`), so
  apps can import this package next to `glassy_ui_ios`.
* Keep `environment` and the `cupertino_ui` range the same as
  `glassy_ui_ios` and `base_widget_flutter`.
* Every widget reads its style from `GlassAndroidTheme` and takes its own
  `style:` that wins over the theme.
* Parameter names follow `glassy_ui_ios` where the widgets match
  (`onPressed`, `selectedIndex`, `onChanged`).

## Before opening a pull request

```sh
dot_shorthand --fix lib
dart fix --apply
dart format .
flutter analyze
flutter test
(cd example && flutter analyze)
```
