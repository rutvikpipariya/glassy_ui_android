import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// A Liquid Glass segmented control. Tap a segment or drag the selection.
///
/// ```dart
/// GlassAndroidSegmentedControl(
///   items: const ['Day', 'Week', 'Month'],
///   selectedIndex: range,
///   onChanged: (i) => setState(() => range = i),
///   style: const GlassAndroidSegmentedControlStyle(
///     selectedColor: Color(0xFF7C4DFF),
///     selectedForegroundColor: Color(0xFFFFFFFF),
///     unselectedForegroundColor: Color(0x99000000),
///   ),
/// )
/// ```
class GlassAndroidSegmentedControl extends StatefulWidget {
  /// Creates a segmented control. A `null` [onChanged] disables it.
  const GlassAndroidSegmentedControl({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    this.height,
    this.style,
  });

  /// The segment titles, left to right.
  final List<String> items;

  /// Index of the selected segment.
  final int selectedIndex;

  /// Called with the index of the newly selected segment. `null` disables
  /// the control.
  final ValueChanged<int>? onChanged;

  /// Height of the control. Defaults to 36.
  final double? height;

  /// Colors, text styles and sizes. Wins over
  /// [GlassAndroidThemeData.segmentedControl].
  final GlassAndroidSegmentedControlStyle? style;

  @override
  State<GlassAndroidSegmentedControl> createState() =>
      _GlassSegmentedControlState();
}

class _GlassSegmentedControlState extends State<GlassAndroidSegmentedControl>
    with TickerProviderStateMixin, GlassAndroidDebugLens {
  @override
  AnimationController get debugLens => _lens;
  static const _pad = 3.0;
  late final AnimationController _x = .unbounded(
    vsync: this,
    value: widget.selectedIndex.toDouble(),
  );
  late final AnimationController _lens = .unbounded(vsync: this);
  double _segW = 1;
  bool _dragging = false;

  @override
  void didUpdateWidget(GlassAndroidSegmentedControl old) {
    super.didUpdateWidget(old);
    if (!_dragging && old.selectedIndex != widget.selectedIndex) {
      _x.spring(widget.selectedIndex.toDouble(), desc: glassSmooth);
    }
  }

  @override
  void dispose() {
    _x.dispose();
    _lens.dispose();
    super.dispose();
  }

  double _posFor(double dx) =>
      ((dx - _pad - _segW / 2) / _segW).clamp(0.0, widget.items.length - 1.0);

  void _settle(int target, {double velocity = 0}) {
    _dragging = false;
    _x.spring(target.toDouble(), velocity: velocity / _segW);
    _lens.spring(0, desc: glassSmooth);
    if (target != widget.selectedIndex) {
      glassHaptic();
      widget.onChanged?.call(target);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final style =
        (GlassAndroidTheme.of(context).segmentedControl ??
                const GlassAndroidSegmentedControlStyle())
            .merge(widget.style);
    assert(
      widget.items.isNotEmpty,
      'GlassAndroidSegmentedControl needs at least one item.',
    );
    final enabled = widget.onChanged != null;
    final h = widget.height ?? style.height ?? 36;
    final radius = style.borderRadius;
    final thumbShape = radius == null
        ? const StadiumBorder()
        : RoundedRectangleBorder(
            borderRadius: .circular((radius - _pad).clamp(0.0, h)),
          ) as ShapeBorder;
    final n = widget.items.length;
    return LayoutBuilder(
      builder: (context, c) {
        _segW = (c.maxWidth - _pad * 2) / n;
        return Semantics(
          enabled: enabled,
          child: IgnorePointer(
            ignoring: !enabled,
            child: Opacity(
              opacity: enabled ? 1 : 0.5,
              child: GestureDetector(
                behavior: .opaque,
                onTapDown: (_) => _lens.spring(1, desc: glassSmooth),
                onTapUp: (d) => _settle(_posFor(d.localPosition.dx).round()),
                onTapCancel: () {
                  if (!_dragging) _lens.spring(0, desc: glassSmooth);
                },
                onHorizontalDragStart: (_) {
                  _dragging = true;
                  _x.stop();
                  _lens.spring(1, desc: glassSmooth);
                },
                onHorizontalDragUpdate: (d) =>
                    _x.value = _posFor(d.localPosition.dx),
                onHorizontalDragEnd: (d) => _settle(
                  _x.value.round(),
                  velocity: d.velocity.pixelsPerSecond.dx,
                ),
                onHorizontalDragCancel: () => _settle(_x.value.round()),
                child: SizedBox(
                  height: h,
                  child: AnimatedBuilder(
                    animation: .merge([_x, _lens]),
                    builder: (context, _) {
                      final pos = _x.value;
                      final lensT = _lens.value.clamp(0.0, 1.3);
                      final selected = pos.round();
                      final thumb = Rect.fromLTWH(
                        _pad + pos * _segW,
                        _pad,
                        _segW,
                        h - _pad * 2,
                      );
                      final lensRect = Rect.fromCenter(
                        center: thumb.center,
                        width: thumb.width * (1 + 0.16 * lensT),
                        height: thumb.height * (1 + 0.5 * lensT),
                      );
                      return Stack(
                        clipBehavior: .none,
                        children: [
                          Positioned.fill(
                            child: LiquidGlass(
                              borderRadius: radius,
                              settings: glassSurface(
                                context,
                                glass: style.glass,
                                background: style.backgroundColor,
                              ),
                            ),
                          ),
                          Positioned.fromRect(
                            rect: thumb,
                            child: Opacity(
                              opacity: (1 - lensT * 1.4).clamp(0.0, 1.0),
                              child: DecoratedBox(
                                decoration: ShapeDecoration(
                                  shape: thumbShape,
                                  color:
                                      style.selectedColor ??
                                      palette.selectedFill,
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              const SizedBox(width: _pad),
                              for (var i = 0; i < n; i++)
                                Expanded(
                                  child: Semantics(
                                    selected: i == selected,
                                    button: true,
                                    child: Center(
                                      child: Text(
                                        widget.items[i],
                                        maxLines: 1,
                                        overflow: .ellipsis,
                                        style: _labelStyle(
                                          context,
                                          style,
                                          palette,
                                          i == selected,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              const SizedBox(width: _pad),
                            ],
                          ),
                          if (lensT > 0.02)
                            Positioned.fromRect(
                              rect: lensRect,
                              child: IgnorePointer(
                                child: LiquidGlass(
                                  borderRadius: radius,
                                  settings: LiquidGlassSettings.clearOf(context)
                                      .copyWith(bevel: 12, refraction: 9),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  TextStyle _labelStyle(
    BuildContext context,
    GlassAndroidSegmentedControlStyle style,
    GlassAndroidPalette palette,
    bool selected,
  ) {
    final custom = selected
        ? style.selectedTextStyle
        : style.unselectedTextStyle;
    final color =
        (selected
            ? style.selectedForegroundColor
            : style.unselectedForegroundColor) ??
        custom?.color ??
        palette.label;
    return glassText(
      context,
      TextStyle(
        fontSize: 14,
        letterSpacing: -0.2,
        fontWeight: selected ? .w600 : .w500,
      ),
      custom,
    ).copyWith(color: color);
  }
}
