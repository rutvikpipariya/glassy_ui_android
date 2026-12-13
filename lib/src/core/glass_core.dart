// ignore_for_file: public_member_api_docs

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

class GlassAndroidSpringCurve extends Curve {
  const GlassAndroidSpringCurve([
    this.description = glassBouncy,
    this.seconds = 0.5,
  ]);

  final SpringDescription description;
  final double seconds;

  @override
  double transformInternal(double t) =>
      SpringSimulation(description, 0, 1, 0).x(t * seconds);
}

double glassCurve(
  Animation<double> animation, {
  Curve curve = const GlassAndroidSpringCurve(),
}) {
  final t = animation.value;
  if (animation.status == .reverse) return Curves.easeInCubic.transform(t);
  return curve.transform(t);
}

LiquidGlassSettings glassPanelSettings(BuildContext context) {
  final custom = GlassAndroidTheme.of(context).panelGlass;
  if (custom != null) return custom;
  final dark = GlassAndroidTheme.brightnessOf(context) == .dark;
  return LiquidGlassSettings.regularOf(context).copyWith(
    bevel: 24,
    refraction: 20,
    tint: dark ? const Color(0x47000000) : const Color(0x38FFFFFF),
    shadowOpacity: dark ? 0.35 : 0.14,
    shadowBlur: 36,
    shadowOffset: const Offset(0, 12),
  );
}

LiquidGlassSettings glassSurface(
  BuildContext context, {
  LiquidGlassSettings? glass,
  Color? background,
  bool panel = false,
}) {
  final base =
      glass ??
      (panel
          ? glassPanelSettings(context)
          : LiquidGlassSettings.regularOf(context));
  return background == null ? base : base.copyWith(tint: background);
}

TextStyle glassText(
  BuildContext context,
  TextStyle style, [
  TextStyle? override,
]) {
  final base = GlassAndroidTheme.of(context).textStyle;
  final merged = base == null ? style : base.merge(style);
  return override == null ? merged : merged.merge(override);
}

Rect glassRectOf(BuildContext context) {
  final box = context.findRenderObject()! as RenderBox;
  return box.localToGlobal(.zero) & box.size;
}

void glassHaptic() => HapticFeedback.selectionClick();

class GlassAndroidPopupRoute<T> extends PopupRoute<T> {
  GlassAndroidPopupRoute({
    required this.builder,
    this.barrierColor,
    this.dismissible = true,
    this.duration = const Duration(milliseconds: 420),
    this.reverseDuration = const Duration(milliseconds: 220),
  });

  final WidgetBuilder builder;
  final bool dismissible;
  final Duration duration;
  final Duration reverseDuration;

  @override
  final Color? barrierColor;

  @override
  bool get barrierDismissible => dismissible;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Duration get transitionDuration => duration;

  @override
  Duration get reverseTransitionDuration => reverseDuration;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => builder(context);
}

class GlassAndroidTextStyles {
  GlassAndroidTextStyles._();

  static TextStyle body(BuildContext context) => glassText(
    context,
    TextStyle(
      fontSize: 17,
      letterSpacing: -0.4,
      color: GlassAndroidPalette.of(context).label,
    ),
  );

  static TextStyle headline(BuildContext context) =>
      body(context).copyWith(fontWeight: .w600);

  static TextStyle subheadline(BuildContext context) => glassText(
    context,
    TextStyle(
      fontSize: 15,
      letterSpacing: -0.2,
      color: GlassAndroidPalette.of(context).secondaryLabel,
    ),
  );

  static TextStyle footnote(BuildContext context) => glassText(
    context,
    TextStyle(
      fontSize: 13,
      letterSpacing: -0.1,
      color: GlassAndroidPalette.of(context).secondaryLabel,
    ),
  );

  static TextStyle largeTitle(BuildContext context) => glassText(
    context,
    TextStyle(
      fontSize: 34,
      fontWeight: .w700,
      letterSpacing: 0.4,
      color: GlassAndroidPalette.of(context).label,
    ),
  );
}
