// ignore_for_file: public_member_api_docs

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/physics.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

const glassBouncy = SpringDescription(mass: 1, stiffness: 420, damping: 20);
const glassSmooth = SpringDescription(mass: 1, stiffness: 300, damping: 30);

final ValueNotifier<double> glassDebugActive = ValueNotifier(0);

mixin GlassAndroidDebugLens<T extends StatefulWidget> on State<T> {
  AnimationController get debugLens;
  void _onDebug() => debugLens.value = glassDebugActive.value;

  @override
  void initState() {
    super.initState();
    glassDebugActive.addListener(_onDebug);
  }

  @override
  void dispose() {
    glassDebugActive.removeListener(_onDebug);
    super.dispose();
  }
}

extension GlassAndroidSpring on AnimationController {
  TickerFuture spring(
    double target, {
    SpringDescription desc = glassBouncy,
    double velocity = 0,
  }) => animateWith(SpringSimulation(desc, value, target, velocity));
}

class GlassAndroidPress extends StatefulWidget {
  const GlassAndroidPress({
    super.key,
    required this.builder,
    this.onTap,
    this.pressedScale = 1.12,
  });

  final Widget Function(BuildContext context, double pressed) builder;
  final VoidCallback? onTap;
  final double pressedScale;

  @override
  State<GlassAndroidPress> createState() => _GlassPressState();
}

class _GlassPressState extends State<GlassAndroidPress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _p = .unbounded(vsync: this);

  @override
  void dispose() {
    _p.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: .opaque,
      onTapDown: (_) => _p.spring(1, desc: glassSmooth),
      onTapUp: (_) {
        widget.onTap?.call();
        _p.spring(0);
      },
      onTapCancel: () => _p.spring(0),
      child: AnimatedBuilder(
        animation: _p,
        builder: (context, _) {
          final t = _p.value;
          return Transform.scale(
            scale: 1 + (widget.pressedScale - 1) * t,
            child: widget.builder(context, t.clamp(0.0, 1.2)),
          );
        },
      ),
    );
  }
}

LiquidGlassSettings glassPressedSettings(LiquidGlassSettings base, double t) =>
    base.copyWith(
      specular: base.specular + 0.35 * t,
      brightness: base.brightness + 0.06 * t,
      shadowOpacity: base.shadowOpacity + 0.05 * t,
    );

/// One tab of a [GlassAndroidTabBar].
class GlassAndroidTabItem {
  /// Creates a tab with an [icon] and a [label].
  const GlassAndroidTabItem(this.icon, this.label, {this.selectedIcon});

  /// Icon of the tab.
  final IconData icon;

  /// Label under the icon.
  final String label;

  /// Icon shown while the tab is selected. Defaults to [icon].
  final IconData? selectedIcon;
}

/// A floating Liquid Glass tab bar. Drag across it to move the selection.
///
/// ```dart
/// GlassAndroidTabBar(
///   items: const [
///     GlassAndroidTabItem(CupertinoIcons.house, 'Home'),
///     GlassAndroidTabItem(CupertinoIcons.person, 'Profile'),
///   ],
///   selectedIndex: tab,
///   onChanged: (i) => setState(() => tab = i),
///   style: const GlassAndroidTabBarStyle(selectedColor: Color(0xFF7C4DFF)),
/// )
/// ```
class GlassAndroidTabBar extends StatefulWidget {
  /// Creates a tab bar.
  const GlassAndroidTabBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    this.height,
    this.style,
  });

  /// The tabs, left to right.
  final List<GlassAndroidTabItem> items;

  /// Index of the selected tab.
  final int selectedIndex;

  /// Called with the index of the newly selected tab.
  final ValueChanged<int> onChanged;

  /// Height of the bar. Defaults to 62.
  final double? height;

  /// Colors, label styles and sizes. Wins over [GlassAndroidThemeData.tabBar].
  final GlassAndroidTabBarStyle? style;

  @override
  State<GlassAndroidTabBar> createState() => _GlassTabBarState();
}

class _GlassTabBarState extends State<GlassAndroidTabBar>
    with TickerProviderStateMixin, GlassAndroidDebugLens {
  @override
  AnimationController get debugLens => _lens;
  static const _pad = 4.0;
  late final AnimationController _x = .unbounded(
    vsync: this,
    value: widget.selectedIndex.toDouble(),
  );
  late final AnimationController _lens = .unbounded(vsync: this, value: 0);
  double _stretch = 0;
  double _itemW = 1;
  bool _dragging = false;

  @override
  void didUpdateWidget(GlassAndroidTabBar old) {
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

  double _posFor(double localX) => ((localX - _pad - _itemW / 2) / _itemW)
      .clamp(-0.25, widget.items.length - 0.75);

  void _settle({double velocity = 0, int? target}) {
    _dragging = false;
    target = (target ?? _x.value.round()).clamp(0, widget.items.length - 1);
    _x.spring(target.toDouble(), velocity: velocity / _itemW);
    _lens.spring(0, desc: glassSmooth);
    setState(() => _stretch = 0);
    if (target != widget.selectedIndex) widget.onChanged(target);
  }

  @override
  Widget build(BuildContext context) {
    final style =
        (GlassAndroidTheme.of(context).tabBar ??
                const GlassAndroidTabBarStyle())
            .merge(widget.style);
    final h = widget.height ?? style.height ?? 62;
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        _itemW = (w - _pad * 2) / widget.items.length;
        return GestureDetector(
          behavior: .opaque,
          onTapDown: (d) {
            _x.stop();
            _lens.spring(1, desc: glassSmooth);
          },
          onTapUp: (d) {
            final target = _posFor(d.localPosition.dx).round();
            _x.spring(target.toDouble());
            Future.delayed(const Duration(milliseconds: 140), () {
              if (mounted && !_dragging) _settle(target: target);
            });
          },
          onTapCancel: () {
            if (!_dragging) _settle();
          },
          onHorizontalDragStart: (d) {
            _dragging = true;
            _x.stop();
            _lens.spring(1, desc: glassSmooth);
          },
          onHorizontalDragUpdate: (d) {
            _x.value = _posFor(d.localPosition.dx);
            setState(() {
              _stretch =
                  _stretch * 0.6 +
                  (d.delta.dx.abs() / 30).clamp(0.0, 0.3) * 0.4;
            });
          },
          onHorizontalDragEnd: (d) =>
              _settle(velocity: d.velocity.pixelsPerSecond.dx),
          onHorizontalDragCancel: _settle,
          child: SizedBox(
            height: h,
            child: AnimatedBuilder(
              animation: .merge([_x, _lens]),
              builder: (context, _) {
                final pos = _x.value;
                final lensT = _lens.value.clamp(0.0, 1.3);
                final selected = pos.round();
                final pill = Rect.fromLTWH(
                  _pad + pos * _itemW,
                  _pad,
                  _itemW,
                  h - _pad * 2,
                );
                final lensRect = Rect.fromCenter(
                  center: pill.center,
                  width: pill.width * (1 + 0.28 * lensT) * (1 + _stretch),
                  height:
                      pill.height * (1 + 0.42 * lensT) * (1 - _stretch * 0.35),
                );
                return Stack(
                  clipBehavior: .none,
                  children: [
                    Positioned.fill(
                      child: LiquidGlass(
                        settings: glassSurface(
                          context,
                          glass: style.glass,
                          background: style.backgroundColor,
                        ),
                        child: Stack(
                          children: [
                            Positioned.fromRect(
                              rect: pill,
                              child: Opacity(
                                opacity: (1 - lensT * 1.6).clamp(0.0, 1.0),
                                child: DecoratedBox(
                                  decoration: ShapeDecoration(
                                    color:
                                        style.indicatorColor ??
                                        GlassAndroidPalette.of(context)
                                            .selectedFill,
                                    shape: const StadiumBorder(),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const .symmetric(horizontal: _pad),
                              child: Row(
                                children: [
                                  for (var i = 0; i < widget.items.length; i++)
                                    Expanded(
                                      child: _TabLabel(
                                        item: widget.items[i],
                                        selected: i == selected,
                                        style: style,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (lensT > 0.02)
                      Positioned.fromRect(
                        rect: lensRect,
                        child: IgnorePointer(
                          child: LiquidGlass(
                            settings: .lerp(
                              LiquidGlassSettings.regularOf(context)
                                  .copyWith(shadowOpacity: 0),
                              .clearOf(context),
                              lensT.clamp(0.0, 1.0),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({
    required this.item,
    required this.selected,
    required this.style,
  });
  final GlassAndroidTabItem item;
  final bool selected;
  final GlassAndroidTabBarStyle style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final labelStyle = selected
        ? style.selectedLabelStyle
        : style.unselectedLabelStyle;
    final color =
        (selected ? style.selectedColor : style.unselectedColor) ??
        labelStyle?.color ??
        (selected ? palette.accent : palette.label);
    return Semantics(
      selected: selected,
      button: true,
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Icon(
            selected ? item.selectedIcon ?? item.icon : item.icon,
            size: style.iconSize ?? 24,
            color: color,
          ),
          const SizedBox(height: 2),
          Text(
            item.label,
            maxLines: 1,
            overflow: .ellipsis,
            style: glassText(
              context,
              const TextStyle(
                fontSize: 10,
                fontWeight: .w600,
                letterSpacing: 0.1,
              ),
              labelStyle,
            ).copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

/// A slider with a knob that turns into a Liquid Glass lens while dragged.
class GlassAndroidSlider extends StatefulWidget {
  /// Creates a slider. A `null` [onChanged] disables it.
  const GlassAndroidSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.onChangeEnd,
    this.min = 0,
    this.max = 1,
    this.style,
  }) : assert(min < max);

  /// The current value, between [min] and [max].
  final double value;

  /// Called while the knob moves. `null` disables the slider.
  final ValueChanged<double>? onChanged;

  /// Called when the finger lifts.
  final ValueChanged<double>? onChangeEnd;

  /// Lowest value.
  final double min;

  /// Highest value.
  final double max;

  /// Colors and track height. Wins over [GlassAndroidThemeData.slider].
  final GlassAndroidSliderStyle? style;

  @override
  State<GlassAndroidSlider> createState() => _GlassSliderState();
}

class _GlassSliderState extends State<GlassAndroidSlider>
    with SingleTickerProviderStateMixin, GlassAndroidDebugLens {
  @override
  AnimationController get debugLens => _t;
  static const _knob = Size(38, 24);
  static const _lensKnob = Size(58, 40);
  late final AnimationController _t = .unbounded(vsync: this, value: 0);

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  double _last = 0;

  void _end() {
    _t.spring(0);
    widget.onChangeEnd?.call(_last);
  }

  @override
  Widget build(BuildContext context) {
    final style =
        (GlassAndroidTheme.of(context).slider ??
                const GlassAndroidSliderStyle())
            .merge(widget.style);
    final palette = GlassAndroidPalette.of(context);
    final enabled = widget.onChanged != null;
    final range = widget.max - widget.min;
    final fraction = ((widget.value - widget.min) / range).clamp(0.0, 1.0);
    final track = style.trackHeight ?? 6;
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final travel = (w - _knob.width).clamp(1.0, double.infinity);
        void update(Offset local) {
          _last =
              widget.min +
              ((local.dx - _knob.width / 2) / travel).clamp(0.0, 1.0) * range;
          widget.onChanged?.call(_last);
        }

        return Semantics(
          slider: true,
          enabled: enabled,
          value: '${(fraction * 100).round()}%',
          child: IgnorePointer(
            ignoring: !enabled,
            child: Opacity(
              opacity: enabled ? 1 : 0.5,
              child: GestureDetector(
                behavior: .opaque,
                onHorizontalDragStart: (d) {
                  _t.spring(1, desc: glassSmooth);
                  update(d.localPosition);
                },
                onHorizontalDragUpdate: (d) => update(d.localPosition),
                onHorizontalDragEnd: (_) => _end(),
                onTapDown: (d) {
                  _t.spring(1, desc: glassSmooth);
                  update(d.localPosition);
                },
                onTapUp: (_) => _end(),
                onTapCancel: () => _t.spring(0),
                child: SizedBox(
                  height: 44,
                  child: AnimatedBuilder(
                    animation: _t,
                    builder: (context, _) {
                      final t = _t.value.clamp(0.0, 1.25);
                      final cx = _knob.width / 2 + fraction * travel;
                      final size = Size.lerp(_knob, _lensKnob, t)!;
                      return Stack(
                        clipBehavior: .none,
                        alignment: .centerLeft,
                        children: [
                          Container(
                            height: track,
                            decoration: BoxDecoration(
                              color: style.inactiveTrackColor ?? palette.fill,
                              borderRadius: .circular(track / 2),
                            ),
                          ),
                          Container(
                            width: cx,
                            height: track,
                            decoration: BoxDecoration(
                              color: style.activeTrackColor ?? palette.accent,
                              borderRadius: .circular(track / 2),
                            ),
                          ),
                          GlassAndroidKnob(
                            center: Offset(cx, 22),
                            size: size,
                            t: t,
                            color: style.thumbColor,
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
}

class GlassAndroidKnob extends StatelessWidget {
  const GlassAndroidKnob({
    super.key,
    required this.center,
    required this.size,
    required this.t,
    this.color,
  });

  final Offset center;
  final Size size;
  final double t;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final white = (1 - t * 1.4).clamp(0.0, 1.0);
    return Positioned(
      left: center.dx - size.width / 2,
      top: center.dy - size.height / 2,
      width: size.width,
      height: size.height,
      child: Stack(
        fit: .expand,
        children: [
          if (t > 0.02)
            LiquidGlass(
              settings: LiquidGlassSettings.clearOf(context)
                  .copyWith(bevel: 14, refraction: 10, specular: 0.9 + 0.2 * t),
            ),
          if (white > 0)
            DecoratedBox(
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                color: (color ?? const Color(0xFFFFFFFF)).withValues(
                  alpha: (color ?? const Color(0xFFFFFFFF)).a * white,
                ),
                shadows: [
                  BoxShadow(
                    color: .fromRGBO(0, 0, 0, 0.12 * white),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                  BoxShadow(
                    color: .fromRGBO(0, 0, 0, 0.04 * white),
                    blurRadius: 1,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// An on/off switch whose knob turns into a Liquid Glass lens while touched.
class GlassAndroidSwitch extends StatefulWidget {
  /// Creates a switch. A `null` [onChanged] disables it.
  const GlassAndroidSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.style,
  });

  /// Whether the switch is on.
  final bool value;

  /// Called with the new value. `null` disables the switch.
  final ValueChanged<bool>? onChanged;

  /// Colors. Wins over [GlassAndroidThemeData.switchStyle].
  final GlassAndroidSwitchStyle? style;

  @override
  State<GlassAndroidSwitch> createState() => _GlassSwitchState();
}

class _GlassSwitchState extends State<GlassAndroidSwitch>
    with TickerProviderStateMixin, GlassAndroidDebugLens {
  @override
  AnimationController get debugLens => _t;
  static const _w = 64.0, _h = 28.0;
  static const _knob = Size(38, 24);
  late final AnimationController _pos = .unbounded(
    vsync: this,
    value: widget.value ? 1 : 0,
  );
  late final AnimationController _t = .unbounded(vsync: this, value: 0);

  @override
  void didUpdateWidget(GlassAndroidSwitch old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) _pos.spring(widget.value ? 1 : 0);
  }

  @override
  void dispose() {
    _pos.dispose();
    _t.dispose();
    super.dispose();
  }

  void _release() {
    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted) _t.spring(0, desc: glassSmooth);
    });
  }

  @override
  Widget build(BuildContext context) {
    final style =
        (GlassAndroidTheme.of(context).switchStyle ??
                const GlassAndroidSwitchStyle())
            .merge(widget.style);
    final palette = GlassAndroidPalette.of(context);
    final enabled = widget.onChanged != null;
    return Semantics(
      toggled: widget.value,
      enabled: enabled,
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: IgnorePointer(
          ignoring: !enabled,
          child: Opacity(
            opacity: enabled ? 1 : 0.5,
            child: GestureDetector(
              behavior: .opaque,
              onTapDown: (_) => _t.spring(1, desc: glassSmooth),
              onTapUp: (_) {
                widget.onChanged?.call(!widget.value);
                _release();
              },
              onTapCancel: _release,
              onHorizontalDragStart: (_) => _t.spring(1, desc: glassSmooth),
              onHorizontalDragUpdate: (d) => _pos.value =
                  (_pos.value + d.delta.dx / (_w - _knob.width - 4)).clamp(
                    0.0,
                    1.0,
                  ),
              onHorizontalDragEnd: (_) {
                final on = _pos.value > 0.5;
                if (on != widget.value) {
                  widget.onChanged?.call(on);
                } else {
                  _pos.spring(on ? 1 : 0);
                }
                _release();
              },
              child: SizedBox(
                width: _w,
                height: _h,
                child: AnimatedBuilder(
                  animation: .merge([_pos, _t]),
                  builder: (context, _) {
                    final p = _pos.value;
                    final t = _t.value.clamp(0.0, 1.25);
                    final size = Size(
                      _knob.width * (1 + 0.38 * t),
                      _knob.height * (1 + 0.55 * t),
                    );
                    final cx =
                        2 +
                        _knob.width / 2 +
                        p.clamp(-0.1, 1.1) * (_w - _knob.width - 4);
                    return Stack(
                      clipBehavior: .none,
                      children: [
                        DecoratedBox(
                          decoration: ShapeDecoration(
                            shape: const StadiumBorder(),
                            color: .lerp(
                              style.inactiveTrackColor ?? palette.fill,
                              style.activeTrackColor ?? palette.success,
                              p.clamp(0.0, 1.0),
                            ),
                          ),
                          child: const SizedBox.expand(),
                        ),
                        GlassAndroidKnob(
                          center: Offset(cx, _h / 2),
                          size: size,
                          t: t,
                          color: style.thumbColor,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GlassAndroidMergePlayground extends StatefulWidget {
  const GlassAndroidMergePlayground({super.key, required this.height});
  final double height;

  @override
  State<GlassAndroidMergePlayground> createState() =>
      _GlassMergePlaygroundState();
}

class _GlassMergePlaygroundState extends State<GlassAndroidMergePlayground> {
  Offset _a = const Offset(125, 125);
  Offset _b = const Offset(240, 140);
  static const _sa = Size(120, 120);
  static const _sb = Size(96, 96);

  Widget _handle(Offset c, Size s, IconData icon, ValueChanged<Offset> move) {
    return Positioned(
      left: c.dx - s.width / 2,
      top: c.dy - s.height / 2,
      width: s.width,
      height: s.height,
      child: GestureDetector(
        onPanUpdate: (d) => move(d.delta),
        child: Center(
          child: Icon(
            icon,
            size: s.width * 0.3,
            color: const Color(0xEEFFFFFF),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: LayoutBuilder(
        builder: (context, c) {
          Offset clampIn(Offset o, Size s) => Offset(
            o.dx.clamp(s.width / 2, c.maxWidth - s.width / 2),
            o.dy.clamp(s.height / 2, widget.height - s.height / 2),
          );
          final dist = (_a - _b).distance;
          final blend = 28.0 + 24 * (1 - (dist / 220).clamp(0.0, 1.0));
          return Stack(
            children: [
              Positioned.fill(
                child: IgnorePointer(
                  child: LiquidGlass(
                    settings: LiquidGlassSettings.clear.copyWith(
                      blend: blend,
                      frost: 0.6,
                    ),
                    shapes: [
                      GlassAndroidShape(
                        .fromCenter(
                          center: _a,
                          width: _sa.width,
                          height: _sa.height,
                        ),
                      ),
                      GlassAndroidShape(
                        .fromCenter(
                          center: _b,
                          width: _sb.width,
                          height: _sb.height,
                        ),
                        30,
                      ),
                    ],
                  ),
                ),
              ),
              _handle(
                _a,
                _sa,
                CupertinoIcons.sparkles,
                (d) => setState(() => _a = clampIn(_a + d, _sa)),
              ),
              _handle(
                _b,
                _sb,
                CupertinoIcons.heart_fill,
                (d) => setState(() => _b = clampIn(_b + d, _sb)),
              ),
            ],
          );
        },
      ),
    );
  }
}
