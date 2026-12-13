import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

GlassAndroidToastStyle _toastStyle(
  BuildContext context,
  GlassAndroidToastStyle? style,
) => (GlassAndroidTheme.of(context).toast ?? const GlassAndroidToastStyle())
    .merge(style);

/// Shows a glass toast at the top of the screen for [duration]. Tap or swipe
/// it to close it early.
void showGlassAndroidToast(
  BuildContext context,
  String message, {
  IconData? icon,
  Duration duration = const Duration(seconds: 2),
  GlassAndroidToastStyle? style,
}) {
  final overlay = Overlay.of(context, rootOverlay: true);
  final s = _toastStyle(context, style);
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => _GlassToast(
      message: message,
      icon: icon,
      duration: duration,
      style: s,
      onDone: entry.remove,
    ),
  );
  overlay.insert(entry);
}

/// Shows a glass loading box over the screen that blocks touches. Call the
/// returned function to hide it.
///
/// ```dart
/// final hide = showGlassAndroidLoading(context, label: 'Saving');
/// await save();
/// hide();
/// ```
VoidCallback showGlassAndroidLoading(
  BuildContext context, {
  String? label,
  GlassAndroidToastStyle? style,
}) {
  final overlay = Overlay.of(context, rootOverlay: true);
  final s = _toastStyle(context, style);
  final visible = ValueNotifier(true);
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => _GlassLoading(
      label: label,
      style: s,
      visible: visible,
      onDone: () {
        entry.remove();
        visible.dispose();
      },
    ),
  );
  overlay.insert(entry);
  var closed = false;
  return () {
    if (closed) return;
    closed = true;
    visible.value = false;
  };
}

class _GlassToast extends StatefulWidget {
  const _GlassToast({
    required this.message,
    required this.duration,
    required this.onDone,
    required this.style,
    this.icon,
  });

  final GlassAndroidToastStyle style;
  final String message;
  final IconData? icon;
  final Duration duration;
  final VoidCallback onDone;

  @override
  State<_GlassToast> createState() => _GlassToastState();
}

class _GlassToastState extends State<_GlassToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = .unbounded(vsync: this);
  Timer? _timer;
  bool _closing = false;

  @override
  void initState() {
    super.initState();
    _t.spring(1);
    _timer = Timer(widget.duration, _close);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _t.dispose();
    super.dispose();
  }

  Future<void> _close() async {
    if (_closing) return;
    _closing = true;
    _timer?.cancel();
    await _t.spring(0, desc: glassSmooth);
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context);
    final palette = GlassAndroidPalette.of(context);
    final style = widget.style;
    final foreground = style.foregroundColor;
    return Positioned(
      top: pad.top + 8,
      left: 16,
      right: 16,
      child: Center(
        child: GestureDetector(
          onTap: _close,
          onVerticalDragEnd: (_) => _close(),
          child: AnimatedBuilder(
            animation: _t,
            builder: (context, child) {
              final t = _t.value;
              final o = t.clamp(0.0, 1.0);
              return Transform.translate(
                offset: Offset(0, -60 * (1 - t)),
                child: Transform.scale(
                  scale: 0.85 + 0.15 * t,
                  child: SizedBox(
                    height: style.height ?? 50,
                    child: LiquidGlass(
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
                ),
              );
            },
            child: Padding(
              padding: const .symmetric(horizontal: 20),
              child: Row(
                mainAxisSize: .min,
                children: [
                  if (widget.icon != null) ...[
                    Icon(
                      widget.icon,
                      size: 19,
                      color: foreground ?? palette.label,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      widget.message,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: _text(context, style),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassLoading extends StatefulWidget {
  const _GlassLoading({
    required this.visible,
    required this.onDone,
    required this.style,
    this.label,
  });

  final GlassAndroidToastStyle style;
  final ValueNotifier<bool> visible;
  final VoidCallback onDone;
  final String? label;

  @override
  State<_GlassLoading> createState() => _GlassLoadingState();
}

class _GlassLoadingState extends State<_GlassLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = .unbounded(vsync: this);

  @override
  void initState() {
    super.initState();
    _t.spring(1, desc: glassSmooth);
    widget.visible.addListener(_onVisible);
  }

  @override
  void dispose() {
    widget.visible.removeListener(_onVisible);
    _t.dispose();
    super.dispose();
  }

  Future<void> _onVisible() async {
    if (widget.visible.value) return;
    await _t.spring(0, desc: glassSmooth);
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _t,
        builder: (context, child) {
          final t = _t.value.clamp(0.0, 1.0);
          return Stack(
            children: [
              Positioned.fill(
                child: ModalBarrier(
                  dismissible: false,
                  color: .fromRGBO(0, 0, 0, 0.12 * t),
                ),
              ),
              Center(
                child: Transform.scale(
                  scale: 0.8 + 0.2 * _t.value,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: 120,
                      minHeight: 120,
                    ),
                    child: LiquidGlass(
                      borderRadius: 30,
                      settings: glassSurface(
                        context,
                        glass: widget.style.glass,
                        background: widget.style.backgroundColor,
                        panel: true,
                      ),
                      opacity: t,
                      child: Opacity(opacity: t, child: child),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        child: Padding(
          padding: const .all(22),
          child: Column(
            mainAxisSize: .min,
            mainAxisAlignment: .center,
            children: [
              CupertinoActivityIndicator(
                radius: 15,
                color: widget.style.foregroundColor,
              ),
              if (widget.label != null) ...[
                const SizedBox(height: 14),
                Text(widget.label!, style: _text(context, widget.style)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

TextStyle _text(BuildContext context, GlassAndroidToastStyle style) {
  final text = glassText(
    context,
    GlassAndroidTextStyles.headline(context).copyWith(fontSize: 15),
    style.textStyle,
  );
  final color = style.foregroundColor;
  return color == null ? text : text.copyWith(color: color);
}
