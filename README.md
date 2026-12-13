# glassy_ui_android

Liquid Glass components for Android in Flutter. Buttons, segmented controls,
tab bars, switches, sliders, lists, menus, alerts, sheets, pickers and toasts,
drawn with a real refraction shader, and **fully customizable from one theme**.

The Android companion of [`glassy_ui_ios`](https://pub.dev/packages/glassy_ui_ios).
Both packages share the same Flutter and Dart requirements and dependency
ranges, and every class here starts with `GlassAndroid`, so you can import
both in the same file with no name clashes.

<p align="center">
  <img src="https://raw.githubusercontent.com/rutvikpipariya/glassy_ui_android/main/screenshots/components.png" width="260" alt="Components">
  <img src="https://raw.githubusercontent.com/rutvikpipariya/glassy_ui_android/main/screenshots/customize_light.png" width="260" alt="Customize, light">
  <img src="https://raw.githubusercontent.com/rutvikpipariya/glassy_ui_android/main/screenshots/customize_dark.png" width="260" alt="Customize, dark">
</p>

## Install

```yaml
dependencies:
  glassy_ui_android: ^0.1.0
```

Needs Flutter 3.47+ and Dart 3.13+, the same as `glassy_ui_ios` and
`base_widget_flutter`. No setup is needed: the shader loads itself the first
time a glass widget is shown.

## Start here

```dart
import 'package:glassy_ui_android/glassy_ui_android.dart';

GlassAndroidSegmentedControl(
  items: const ['Day', 'Week', 'Month'],
  selectedIndex: range,
  onChanged: (i) => setState(() => range = i),
)

GlassAndroidButton(
  label: 'Continue',
  variant: .glassProminent,
  onPressed: () {},
)

GlassAndroidSwitch(value: on, onChanged: (v) => setState(() => on = v))
```

Like Flutter's own widgets, a `null` callback (`onPressed`, `onChanged`)
disables the control.

## Customize everything

There are three levels. Each one wins over the one before it.

### 1. One theme for the whole app

Put `GlassAndroidTheme` in your app's `builder`, so dialogs, sheets, menus and
toasts get it too:

```dart
MaterialApp(
  builder: (context, child) => GlassAndroidTheme(
    data: const GlassAndroidThemeData(
      accentColor: Color(0xFF7C4DFF),
      textStyle: TextStyle(fontFamily: 'Inter'),
      button: GlassAndroidButtonStyle(
        backgroundColor: Color(0xFF7C4DFF),
        foregroundColor: Color(0xFFFFFFFF),
      ),
      segmentedControl: GlassAndroidSegmentedControlStyle(
        selectedColor: Color(0xFF7C4DFF),
        selectedForegroundColor: Color(0xFFFFFFFF),
        unselectedForegroundColor: Color(0x99000000),
      ),
      dialog: GlassAndroidDialogStyle(
        titleStyle: TextStyle(fontSize: 20),
      ),
    ),
    child: child!,
  ),
  home: const HomePage(),
)
```

| Theme field | What it changes |
|---|---|
| `brightness` | Forces light or dark. `null` follows your app's theme. |
| `accentColor` | Selected tabs, sliders, checkboxes, prominent buttons, cursors. |
| `lightPalette`, `darkPalette` | Every color, for example `GlassAndroidPalette.light.copyWith(label: …)`. |
| `textStyle` | Base text style of every widget, for example the font family. |
| `glass`, `panelGlass` | The glass look of controls, and of menus, dialogs, sheets and toasts. |
| One style per component | See the table below. |

### 2. One widget

Every widget takes a `style:`. Only the fields you set change:

```dart
GlassAndroidSegmentedControl(
  items: const ['List', 'Grid'],
  selectedIndex: view,
  onChanged: (i) => setState(() => view = i),
  style: const GlassAndroidSegmentedControlStyle(
    backgroundColor: Color(0x14000000),
    selectedColor: Color(0xFF34C759),
    selectedForegroundColor: Color(0xFFFFFFFF),
    unselectedForegroundColor: Color(0xFF8E8E93),
    selectedTextStyle: TextStyle(fontWeight: FontWeight.w800),
    unselectedTextStyle: TextStyle(fontSize: 13),
    height: 40,
    borderRadius: 10,
  ),
)
```

### 3. A part of the screen

Nest a theme with `copyWith`:

```dart
GlassAndroidTheme(
  data: GlassAndroidTheme.of(context).copyWith(accentColor: const Color(0xFFFF2D55)),
  child: const DangerZone(),
)
```

### Component styles

| Widget or function | Style class | Theme field | Main fields |
|---|---|---|---|
| `GlassAndroidButton`, `GlassAndroidTextButton` | `GlassAndroidButtonStyle` | `button` | `backgroundColor`, `foregroundColor`, `disabledForegroundColor`, `textStyle`, `iconSize`, `height`, `padding`, `borderRadius`, `pressedScale`, `glass` |
| `GlassAndroidIconButton`, `GlassAndroidButtonGroup`, `GlassAndroidBackButton`, `GlassAndroidToolbarGroup` | `GlassAndroidButtonStyle` | `iconButton` | same as above |
| `GlassAndroidSegmentedControl` | `GlassAndroidSegmentedControlStyle` | `segmentedControl` | `backgroundColor`, `selectedColor`, `selectedForegroundColor`, `unselectedForegroundColor`, `selectedTextStyle`, `unselectedTextStyle`, `height`, `borderRadius`, `glass` |
| `GlassAndroidTabBar`, `GlassAndroidTabScaffold` | `GlassAndroidTabBarStyle` | `tabBar` | `backgroundColor`, `indicatorColor`, `selectedColor`, `unselectedColor`, `selectedLabelStyle`, `unselectedLabelStyle`, `iconSize`, `height`, `glass` |
| `GlassAndroidSwitch` | `GlassAndroidSwitchStyle` | `switchStyle` | `activeTrackColor`, `inactiveTrackColor`, `thumbColor` |
| `GlassAndroidSlider` | `GlassAndroidSliderStyle` | `slider` | `activeTrackColor`, `inactiveTrackColor`, `thumbColor`, `trackHeight` |
| `GlassAndroidCheckbox`, `GlassAndroidRadio` | `GlassAndroidCheckboxStyle` | `checkbox` | `activeColor`, `checkColor`, `borderColor`, `size` |
| `GlassAndroidStepper` | `GlassAndroidStepperStyle` | `stepper` | `backgroundColor`, `foregroundColor`, `disabledForegroundColor`, `pressedColor`, `separatorColor`, `iconSize`, `width`, `height`, `glass` |
| `GlassAndroidTextField`, `GlassAndroidSearchBar` | `GlassAndroidTextFieldStyle` | `textField` | `backgroundColor`, `textStyle`, `placeholderStyle`, `iconColor`, `cursorColor`, `clearButtonColor`, `height`, `borderRadius`, `glass` |
| `GlassAndroidProgressBar` | `GlassAndroidProgressBarStyle` | `progressBar` | `color`, `trackColor`, `height` |
| `GlassAndroidPageControl` | `GlassAndroidPageControlStyle` | `pageControl` | `activeColor`, `inactiveColor`, `backgroundColor`, `glass` |
| `GlassAndroidBadge` | `GlassAndroidBadgeStyle` | `badge` | `backgroundColor`, `foregroundColor`, `textStyle` |
| `GlassAndroidListSection`, `GlassAndroidListTile`, `GlassAndroidDisclosureTile` | `GlassAndroidListStyle` | `list` | `backgroundColor`, `pressedColor`, `separatorColor`, `chevronColor`, `destructiveColor`, `titleStyle`, `subtitleStyle`, `additionalInfoStyle`, `headerStyle`, `footerStyle`, `borderRadius`, `glass` |
| `GlassAndroidNavigationBar`, `GlassAndroidScaffold` | `GlassAndroidNavigationBarStyle` | `navigationBar` | `backgroundColor`, `titleStyle`, `largeTitleStyle`, `glass` |
| `GlassAndroidPopupMenu`, `GlassAndroidContextMenu`, `GlassAndroidMenuPanel` | `GlassAndroidMenuStyle` | `menu` | `backgroundColor`, `highlightColor`, `separatorColor`, `foregroundColor`, `destructiveColor`, `textStyle`, `subtitleStyle`, `headerStyle`, `borderRadius`, `glass` |
| `showGlassAndroidAlert`, `showGlassAndroidActionSheet` | `GlassAndroidDialogStyle` | `dialog` | `backgroundColor`, `barrierColor`, `titleStyle`, `messageStyle`, `actionColor`, `defaultActionColor`, `destructiveActionColor`, `cancelActionColor`, `actionTextStyle`, `borderRadius`, `glass` |
| `showGlassAndroidSheet` | `GlassAndroidSheetStyle` | `sheet` | `backgroundColor`, `barrierColor`, `grabberColor`, `borderRadius`, `glass` |
| `showGlassAndroidToast`, `showGlassAndroidLoading` | `GlassAndroidToastStyle` | `toast` | `backgroundColor`, `foregroundColor`, `textStyle`, `height`, `glass` |
| `showGlassAndroidPicker`, `showGlassAndroidDatePicker` | `GlassAndroidPickerStyle` | `picker` | `titleStyle`, `itemTextStyle`, `confirmColor`, `cancelColor` |

`backgroundColor` tints the glass. A translucent color keeps the glass
visible; an opaque one gives a solid button or panel.

Every style has `copyWith` and `merge`, and `GlassAndroidThemeData` has
`copyWith`.

### Icons

The icons the widgets draw themselves come from `GlassAndroidThemeData.icons`,
so you can swap in your own icon set, for example Material icons:

```dart
GlassAndroidThemeData(
  icons: GlassAndroidIcons(
    back: Icons.arrow_back,
    disclosure: Icons.chevron_right,
    checkmark: Icons.check,
  ),
)
```

| Field | Used by |
| --- | --- |
| `back` | `GlassAndroidBackButton`, submenu back row |
| `disclosure` | List tile and submenu chevrons |
| `checkmark` | Checkbox, selected menu row, picker done button |
| `increment`, `decrement` | `GlassAndroidStepper` |
| `search`, `clear`, `close` | `GlassAndroidSearchBar`; `close` is also the picker's cancel button |

Icons you pass in yourself, such as tab or button icons, are never changed.

## Components

**Buttons:** `GlassAndroidButton` (variants `glass`, `glassProminent`,
`bordered`, `borderedProminent`, `plain`; sizes `small`, `medium`, `large`),
`GlassAndroidIconButton`, `GlassAndroidTextButton`, `GlassAndroidButtonGroup`,
`GlassAndroidBackButton`.

**Controls:** `GlassAndroidSegmentedControl`, `GlassAndroidSwitch`,
`GlassAndroidSlider`, `GlassAndroidStepper`, `GlassAndroidCheckbox`,
`GlassAndroidRadio`, `GlassAndroidTextField`, `GlassAndroidSearchBar`,
`GlassAndroidProgressBar`, `GlassAndroidPageControl`, `GlassAndroidBadge`.

**Navigation:** `GlassAndroidScaffold` (large title that shrinks on scroll),
`GlassAndroidNavigationBar`, `GlassAndroidTabBar`, `GlassAndroidTabScaffold`,
`GlassAndroidToolbar`, `GlassAndroidToolbarGroup`.

**Lists:** `GlassAndroidListSection`, `GlassAndroidListTile`,
`GlassAndroidDisclosureTile`, `GlassAndroidListIcon`, `GlassAndroidSwipeActions`.

**Menus:** `GlassAndroidPopupMenu`, `GlassAndroidContextMenu` (long press),
`GlassAndroidMenuPanel`, with `GlassAndroidMenuItem` (submenus with
`children:`), `GlassAndroidMenuDivider`, `GlassAndroidMenuHeader`.

**Presenters:**

```dart
await showGlassAndroidAlert(
  context: context,
  title: 'Delete photo?',
  message: 'This cannot be undone.',
  actions: [
    const GlassAndroidAlertAction(label: 'Cancel'),
    GlassAndroidAlertAction(label: 'Delete', destructive: true, onPressed: delete),
  ],
);

await showGlassAndroidActionSheet(context: context, actions: [...], cancel: ...);
final value = await showGlassAndroidSheet<String>(context: context, builder: ...);
final index = await showGlassAndroidPicker(context: context, items: ['S', 'M', 'L']);
final date = await showGlassAndroidDatePicker(context: context, mode: .date);
showGlassAndroidToast(context, 'Saved', icon: CupertinoIcons.checkmark_alt);
final hide = showGlassAndroidLoading(context, label: 'Saving');
```

**Your own glass:** `LiquidGlass` puts any widget on glass, and
`LiquidGlassSettings` controls bevel, refraction, frost, tint, highlight and
shadow.

## Using it with glassy_ui_ios

The two packages never clash, so one screen can pick per platform:

```dart
import 'package:glassy_ui_android/glassy_ui_android.dart';
import 'package:glassy_ui_ios/glassy_ui_ios.dart';

Widget saveButton(VoidCallback onSave) => Platform.isIOS
    ? GlassButton(label: 'Save', onPressed: onSave)
    : GlassAndroidButton(label: 'Save', onPressed: onSave);
```

Parameter names follow `glassy_ui_ios` where the widgets match: `onPressed`
for buttons, `selectedIndex` and `onChanged` for segmented controls and tab
bars, and `value` with `onChanged` for switches and sliders.

| Package | Flutter | Dart | material_ui | cupertino_ui |
|---|---|---|---|---|
| glassy_ui_ios 0.6.x | >= 3.47 | ^3.13 | ^1.12.0 | ^1.1.7 |
| glassy_ui_android 0.1.x | >= 3.47 | ^3.13 | (not used) | ^1.1.7 |
| base_widget_flutter 3.0.x | >= 3.47 | ^3.13 | ^1.11.0 | (not used) |

## How it renders

The glass is a fragment shader applied as a backdrop filter. It needs
Impeller, Flutter's default renderer on Android. Where shaders are not
supported (`LiquidGlassShader.isSupported` is `false`), the glass falls back
to a blur with the same tint, so nothing breaks. The widgets work on iOS too,
but on iOS you probably want the native `glassy_ui_ios`.

## Example

The [example app](example/lib/main.dart) has every component, and a
Customize screen that changes the theme live.

## License

MIT
