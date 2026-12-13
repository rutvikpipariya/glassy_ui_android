import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/gestures.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// A height a [showGlassAndroidSheet] sheet snaps to.
class GlassAndroidDetent {
  /// A fraction of the available height, from 0 to 1.
  const GlassAndroidDetent.fraction(this.value) : isFraction = true;

  /// A fixed height.
  const GlassAndroidDetent.height(this.value) : isFraction = false;

  /// Half the available height.
  static const medium = GlassAndroidDetent.fraction(0.5);

  /// The full available height.
  static const large = GlassAndroidDetent.fraction(1);

  /// The fraction or the height.
  final double value;

  /// Whether [value] is a fraction.
  final bool isFraction;

  /// The height in pixels for an available height of [max].
  double resolve(double max) => isFraction ? value * max : math.min(value, max);
}

/// Shows a Liquid Glass bottom sheet that snaps to [detents] and returns the
/// value it is popped with.
///
/// ```dart
/// final picked = await showGlassAndroidSheet<String>(
///   context: context,
///   builder: (context) => ListView(children: [...]),
/// );
/// ```
Future<T?> showGlassAndroidSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  List<GlassAndroidDetent> detents = const [.medium, .large],
  bool showGrabber = true,
  bool dismissible = true,
  GlassAndroidSheetStyle? style,
}) {
  assert(detents.isNotEmpty);
  final s =
      (GlassAndroidTheme.of(context).sheet ?? const GlassAndroidSheetStyle())
          .merge(style);
  return Navigator.of(context, rootNavigator: true).push(
    GlassAndroidPopupRoute<T>(
      dismissible: dismissible,
      duration: const Duration(milliseconds: 460),
      reverseDuration: const Duration(milliseconds: 260),
      builder: (context) => _GlassSheet(
        detents: detents,
        showGrabber: showGrabber,
        dismissible: dismissible,
        builder: builder,
        style: s,
      ),
    ),
  );
}

class _GlassSheet extends StatefulWidget {
  const _GlassSheet({
    required this.detents,
    required this.showGrabber,
    required this.dismissible,
    required this.builder,
    required this.style,
  });

  final GlassAndroidSheetStyle style;
  final List<GlassAndroidDetent> detents;
  final bool showGrabber;
  final bool dismissible;
  final WidgetBuilder builder;

  @override
  State<_GlassSheet> createState() => _GlassSheetState();
}

class _GlassSheetState extends State<_GlassSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _h = .unbounded(vsync: this);
  List<double> _heights = const [];
  bool _ready = false;

  @override
  void dispose() {
    _h.dispose();
    super.dispose();
  }

  int? _pointer;
  Offset _start = .zero;
  bool _dragging = false;
  bool _contentScrolled = false;
  VelocityTracker? _tracker;

  bool get _atMax => _h.value >= _heights.last - 0.5;

  void _drag(double dy) {
    _h.value -= _atMax && dy < 0 ? dy * 0.2 : dy;
  }

  void _pointerDown(PointerDownEvent e) {
    if (_pointer != null) return;
    _pointer = e.pointer;
    _start = e.position;
    _dragging = false;
    _contentScrolled = false;
    _tracker = VelocityTracker.withKind(e.kind)
      ..addPosition(e.timeStamp, e.position);
    _h.stop();
  }

  void _pointerMove(PointerMoveEvent e) {
    if (e.pointer != _pointer) return;
    _tracker?.addPosition(e.timeStamp, e.position);
    if (!_dragging) {
      final d = e.position - _start;
      if (d.dy.abs() < d.dx.abs()) return;
      if (_atMax && (_contentScrolled || d.dy.abs() < 24)) return;
      if (!_atMax && d.dy.abs() < 6) return;
      _dragging = true;
    }
    _drag(e.delta.dy);
  }

  void _pointerUp(PointerEvent e) {
    if (e.pointer != _pointer) return;
    _pointer = null;
    final velocity = _tracker?.getVelocity().pixelsPerSecond.dy ?? 0;
    _tracker = null;
    if (_dragging) {
      _dragging = false;
      _dragEnd(velocity);
    } else if (!_heights.contains(_h.value)) {
      _dragEnd(0);
    }
  }

  bool _onScroll(ScrollNotification n) {
    if (n is ScrollStartNotification && n.dragDetails != null) {
      _contentScrolled = true;
    }
    if (n is OverscrollNotification &&
        !_dragging &&
        _pointer != null &&
        n.dragDetails != null &&
        n.overscroll < 0) {
      _dragging = true;
      _drag(-n.overscroll);
    }
    return false;
  }

  void _dragEnd(double v) {
    final projected = _h.value - v * 0.18;
    if (widget.dismissible &&
        (projected < _heights.first * 0.55 ||
            (v > 1400 && _h.value <= _heights.first + 1))) {
      Navigator.pop(context);
      return;
    }
    var target = _heights.first;
    for (final h in _heights) {
      if ((h - projected).abs() < (target - projected).abs()) target = h;
    }
    _h.spring(target, desc: glassSmooth, velocity: -v);
  }

  @override
  Widget build(BuildContext context) {
    final animation = ModalRoute.of(context)!.animation!;
    final palette = GlassAndroidPalette.of(context);
    final pad = MediaQuery.paddingOf(context);
    final insets = MediaQuery.viewInsetsOf(context);
    return LayoutBuilder(
      builder: (context, c) {
        final max = c.maxHeight - pad.top - 10 - insets.bottom;
        final heights = widget.detents.map((d) => d.resolve(max)).toList()
          ..sort();
        if (!_ready || heights.length != _heights.length) {
          _h.value = heights.first;
          _ready = true;
        }
        _heights = heights;
        final content = widget.builder(context);
        return AnimatedBuilder(
          animation: .merge([animation, _h]),
          builder: (context, _) {
            final v = glassCurve(
              animation,
              curve: const GlassAndroidSpringCurve(glassSmooth),
            );
            final h = _h.value.clamp(60.0, max * 1.05);
            final p = heights.length > 1
                ? ((h - heights.first) / (heights.last - heights.first)).clamp(
                    0.0,
                    1.0,
                  )
                : (h >= max - 1 ? 1.0 : 0.0);
            final inset = 8 * (1 - p);
            final style = widget.style;
            final radius = style.borderRadius ?? 36;
            final barrier = style.barrierColor ?? const Color(0x40000000);
            final panel = glassSurface(
              context,
              glass: style.glass,
              background: style.backgroundColor,
              panel: true,
            );
            final settings = panel.copyWith(
              shadowOpacity: panel.shadowOpacity * (1 - 0.4 * p),
            );
            return Stack(
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: barrier.withValues(
                        alpha: barrier.a * p * animation.value.clamp(0.0, 1.0),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: inset,
                  right: inset,
                  bottom: inset + insets.bottom - (1 - v) * (h + 40),
                  height: h,
                  child: Listener(
                    onPointerDown: _pointerDown,
                    onPointerMove: _pointerMove,
                    onPointerUp: _pointerUp,
                    onPointerCancel: _pointerUp,
                    child: LiquidGlass(
                      borderRadius: radius,
                      settings: settings,
                      child: ClipRRect(
                        borderRadius: .circular(radius),
                        child: MediaQuery.removePadding(
                          context: context,
                          removeTop: true,
                          child: Column(
                            children: [
                              if (widget.showGrabber)
                                SizedBox(
                                  height: 18,
                                  child: Center(
                                    child: Container(
                                      width: 36,
                                      height: 5,
                                      decoration: ShapeDecoration(
                                        shape: const StadiumBorder(),
                                        color:
                                            style.grabberColor ??
                                            palette.tertiaryLabel,
                                      ),
                                    ),
                                  ),
                                ),
                              Expanded(
                                child: NotificationListener<ScrollNotification>(
                                  onNotification: _onScroll,
                                  child: ScrollConfiguration(
                                    behavior: _SheetScrollBehavior(
                                      locked: !_atMax,
                                    ),
                                    child: content,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _SheetScrollBehavior extends ScrollBehavior {
  const _SheetScrollBehavior({required this.locked});

  final bool locked;

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) => locked
      ? const NeverScrollableScrollPhysics()
      : const ClampingScrollPhysics();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;

  @override
  bool shouldNotify(_SheetScrollBehavior oldDelegate) =>
      oldDelegate.locked != locked;
}
