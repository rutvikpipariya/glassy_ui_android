import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:glassy_ui_android/src/buttons/glass_button.dart';
import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/overlays/glass_alert.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// Shows a Liquid Glass action sheet from the bottom with [actions] and an
/// optional separate [cancel] action.
Future<void> showGlassAndroidActionSheet({
  required BuildContext context,
  String? title,
  String? message,
  required List<GlassAndroidAlertAction> actions,
  GlassAndroidAlertAction? cancel,
  GlassAndroidDialogStyle? style,
}) {
  final s =
      (GlassAndroidTheme.of(context).dialog ?? const GlassAndroidDialogStyle())
          .merge(style);
  return Navigator.of(context, rootNavigator: true).push(
    GlassAndroidPopupRoute<void>(
      barrierColor: s.barrierColor ?? const Color(0x33000000),
      builder: (context) => _GlassActionSheet(
        title: title,
        message: message,
        actions: actions,
        cancel: cancel,
        style: s,
      ),
    ),
  );
}

class _GlassActionSheet extends StatelessWidget {
  const _GlassActionSheet({
    required this.actions,
    required this.style,
    this.title,
    this.message,
    this.cancel,
  });

  final GlassAndroidDialogStyle style;

  final String? title;
  final String? message;
  final List<GlassAndroidAlertAction> actions;
  final GlassAndroidAlertAction? cancel;

  @override
  Widget build(BuildContext context) {
    final animation = ModalRoute.of(context)!.animation!;
    final pad = MediaQuery.paddingOf(context);
    final hasHeader = title != null || message != null;
    return Align(
      alignment: .bottomCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: .fromLTRB(8, pad.top + 8, 8, pad.bottom + 8),
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) => FractionalTranslation(
              translation: Offset(
                0,
                1.1 *
                    (1 -
                        glassCurve(
                          animation,
                          curve: const GlassAndroidSpringCurve(glassSmooth),
                        )),
              ),
              child: child,
            ),
            child: LiquidGlass(
              borderRadius: style.borderRadius ?? 34,
              settings: glassSurface(
                context,
                glass: style.glass,
                background: style.backgroundColor,
                panel: true,
              ),
              child: SingleChildScrollView(
                padding: const .all(14),
                child: Column(
                  mainAxisSize: .min,
                  children: [
                    if (hasHeader)
                      Padding(
                        padding: const .fromLTRB(12, 6, 12, 16),
                        child: Column(
                          children: [
                            if (title != null)
                              Text(
                                title!,
                                textAlign: .center,
                                style: glassText(
                                  context,
                                  GlassAndroidTextStyles.footnote(context)
                                      .copyWith(fontWeight: .w600),
                                  style.titleStyle,
                                ),
                              ),
                            if (message != null)
                              Padding(
                                padding: const .only(top: 4),
                                child: Text(
                                  message!,
                                  textAlign: .center,
                                  style: glassText(
                                    context,
                                    GlassAndroidTextStyles.footnote(context),
                                    style.messageStyle,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    for (var i = 0; i < actions.length; i++) ...[
                      if (i > 0) const SizedBox(height: 8),
                      GlassAndroidActionButton(
                        action: actions[i],
                        style: style,
                      ),
                    ],
                    if (cancel != null) ...[
                      Container(
                        height: 1,
                        margin: const .symmetric(vertical: 12, horizontal: 6),
                        color: GlassAndroidPalette.of(context).separator,
                      ),
                      GlassAndroidButton(
                        label: cancel!.label,
                        expand: true,
                        size: .large,
                        variant: .bordered,
                        color:
                            style.cancelActionColor ??
                            GlassAndroidPalette.of(context).label,
                        bold: true,
                        style: GlassAndroidButtonStyle(
                          textStyle: style.actionTextStyle,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          cancel!.onPressed?.call();
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
