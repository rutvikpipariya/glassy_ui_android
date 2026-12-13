import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/buttons/glass_button.dart';
import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// A button of an alert or action sheet.
class GlassAndroidAlertAction {
  /// Creates an action.
  const GlassAndroidAlertAction({
    required this.label,
    this.onPressed,
    this.isDefault = false,
    this.destructive = false,
  });

  /// The text.
  final String label;

  /// Called on tap, after the dialog closes.
  final VoidCallback? onPressed;

  /// Highlights the action as the default one.
  final bool isDefault;

  /// Draws the action in the destructive color.
  final bool destructive;
}

GlassAndroidDialogStyle _dialogStyle(
  BuildContext context,
  GlassAndroidDialogStyle? style,
) => (GlassAndroidTheme.of(context).dialog ?? const GlassAndroidDialogStyle())
    .merge(style);

/// Shows a Liquid Glass alert with a title, a message, optional [content]
/// and [actions]. Two actions sit side by side, more are stacked.
///
/// ```dart
/// showGlassAndroidAlert(
///   context: context,
///   title: 'Delete photo?',
///   message: 'This cannot be undone.',
///   actions: [
///     const GlassAndroidAlertAction(label: 'Cancel'),
///     GlassAndroidAlertAction(label: 'Delete', destructive: true, onPressed: delete),
///   ],
/// );
/// ```
Future<void> showGlassAndroidAlert({
  required BuildContext context,
  String? title,
  String? message,
  Widget? content,
  required List<GlassAndroidAlertAction> actions,
  bool barrierDismissible = false,
  GlassAndroidDialogStyle? style,
}) {
  final s = _dialogStyle(context, style);
  return Navigator.of(context, rootNavigator: true).push(
    GlassAndroidPopupRoute<void>(
      barrierColor: s.barrierColor ?? const Color(0x33000000),
      dismissible: barrierDismissible,
      builder: (context) => _GlassAlert(
        title: title,
        message: message,
        content: content,
        actions: actions,
        style: s,
      ),
    ),
  );
}

/// A full-width button for a [GlassAndroidAlertAction]. Closes the dialog
/// and then calls the action.
class GlassAndroidActionButton extends StatelessWidget {
  /// Creates an action button.
  const GlassAndroidActionButton({
    super.key,
    required this.action,
    this.height,
    this.style,
  });

  /// The action.
  final GlassAndroidAlertAction action;

  /// Size preset. Defaults to large.
  final GlassAndroidButtonSize? height;

  /// Colors and text style. Wins over [GlassAndroidThemeData.dialog].
  final GlassAndroidDialogStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s = _dialogStyle(context, style);
    final color = action.destructive
        ? s.destructiveActionColor ?? palette.destructive
        : action.isDefault
        ? s.defaultActionColor ?? palette.accent
        : s.actionColor ?? palette.label;
    return GlassAndroidButton(
      label: action.label,
      expand: true,
      size: height ?? .large,
      variant: action.isDefault ? .borderedProminent : .bordered,
      color: color,
      bold: action.isDefault,
      style: GlassAndroidButtonStyle(textStyle: s.actionTextStyle),
      onPressed: () {
        Navigator.pop(context);
        action.onPressed?.call();
      },
    );
  }
}

class _GlassAlert extends StatelessWidget {
  const _GlassAlert({
    required this.actions,
    required this.style,
    this.title,
    this.message,
    this.content,
  });

  final String? title;
  final String? message;
  final Widget? content;
  final List<GlassAndroidAlertAction> actions;
  final GlassAndroidDialogStyle style;

  @override
  Widget build(BuildContext context) {
    final animation = ModalRoute.of(context)!.animation!;
    final size = MediaQuery.sizeOf(context);
    final insets = MediaQuery.viewInsetsOf(context);
    final width = math.min(300.0, size.width - 48);
    final buttons = actions.length == 2
        ? Row(
            children: [
              Expanded(
                child: GlassAndroidActionButton(
                  action: actions[0],
                  style: style,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GlassAndroidActionButton(
                  action: actions[1],
                  style: style,
                ),
              ),
            ],
          )
        : Column(
            children: [
              for (var i = 0; i < actions.length; i++) ...[
                if (i > 0) const SizedBox(height: 8),
                GlassAndroidActionButton(action: actions[i], style: style),
              ],
            ],
          );
    return Padding(
      padding: .only(bottom: insets.bottom),
      child: Center(
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            final v = glassCurve(
              animation,
              curve: const GlassAndroidSpringCurve(glassSmooth),
            );
            final o = animation.value.clamp(0.0, 1.0);
            return Transform.scale(
              scale: 1.12 - 0.12 * v,
              child: SizedBox(
                width: width,
                child: LiquidGlass(
                  borderRadius: style.borderRadius ?? 34,
                  settings: glassSurface(
                    context,
                    glass: style.glass,
                    background: style.backgroundColor,
                    panel: true,
                  ),
                  opacity: o,
                  child: Opacity(opacity: o, child: child),
                ),
              ),
            );
          },
          child: Padding(
            padding: const .fromLTRB(16, 22, 16, 16),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .start,
              children: [
                if (title != null)
                  Padding(
                    padding: const .symmetric(horizontal: 6),
                    child: Text(
                      title!,
                      style: glassText(
                        context,
                        GlassAndroidTextStyles.headline(context),
                        style.titleStyle,
                      ),
                    ),
                  ),
                if (message != null)
                  Padding(
                    padding: const .fromLTRB(6, 6, 6, 0),
                    child: Text(
                      message!,
                      style: glassText(
                        context,
                        GlassAndroidTextStyles.subheadline(context).copyWith(
                          color: GlassAndroidPalette.of(context).label,
                        ),
                        style.messageStyle,
                      ),
                    ),
                  ),
                if (content != null)
                  Padding(
                    padding: const .fromLTRB(6, 14, 6, 0),
                    child: content,
                  ),
                const SizedBox(height: 20),
                buttons,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
