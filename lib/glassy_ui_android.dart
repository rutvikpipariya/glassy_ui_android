/// Liquid Glass components for Android, drawn with a fragment shader.
///
/// * Wrap your app in [GlassAndroidTheme] to set colors, fonts, glass and a
///   style per component for every widget at once.
/// * Every widget also takes its own `style:` (for example
///   [GlassAndroidSegmentedControlStyle]) that wins over the theme.
/// * All names start with `GlassAndroid`, so this package can be imported
///   next to `glassy_ui_ios` in the same file without clashes.
library;

export 'package:glassy_ui_android/src/buttons/glass_button.dart';
export 'package:glassy_ui_android/src/controls/glass_controls.dart';
export 'package:glassy_ui_android/src/controls/glass_segmented_control.dart';
export 'package:glassy_ui_android/src/liquid_glass/components.dart'
    show
        GlassAndroidSlider,
        GlassAndroidSwitch,
        GlassAndroidTabBar,
        GlassAndroidTabItem;
export 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart'
    show GlassAndroidShape, LiquidGlass, LiquidGlassSettings, LiquidGlassShader;
export 'package:glassy_ui_android/src/lists/glass_list.dart';
export 'package:glassy_ui_android/src/menus/glass_context_menu.dart';
export 'package:glassy_ui_android/src/menus/glass_menu_panel.dart';
export 'package:glassy_ui_android/src/menus/glass_popup_menu.dart';
export 'package:glassy_ui_android/src/navigation/glass_navigation_bar.dart';
export 'package:glassy_ui_android/src/navigation/glass_search_bar.dart';
export 'package:glassy_ui_android/src/navigation/glass_toolbar.dart';
export 'package:glassy_ui_android/src/overlays/glass_action_sheet.dart';
export 'package:glassy_ui_android/src/overlays/glass_alert.dart';
export 'package:glassy_ui_android/src/overlays/glass_bottom_sheet.dart';
export 'package:glassy_ui_android/src/overlays/glass_picker.dart';
export 'package:glassy_ui_android/src/overlays/glass_toast.dart';
export 'package:glassy_ui_android/src/theme/glass_android_icons.dart';
export 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
export 'package:glassy_ui_android/src/theme/glass_android_theme.dart';
