import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// Loads the Liquid Glass fragment shader.
///
/// Widgets load it on their own the first time they are shown. Call [load]
/// in `main()` only to have it ready before the first frame.
class LiquidGlassShader {
  LiquidGlassShader._();

  static final ValueNotifier<ui.FragmentProgram?> _program = ValueNotifier(
    null,
  );
  static Future<void>? _loading;

  /// The loaded shader, or `null` before it is loaded or where shaders are
  /// not supported (for example without Impeller). Glass is then drawn with
  /// a blur.
  static ui.FragmentProgram? get program => _program.value;

  /// Whether this device can draw the shader.
  static bool get isSupported => ui.ImageFilter.isShaderFilterSupported;

  /// Loads the shader once. Safe to call many times.
  static Future<void> load() => _loading ??= _load();

  static Future<void> _load() async {
    if (!isSupported) return;
    try {
      _program.value = await ui.FragmentProgram.fromAsset(
        'packages/glassy_ui_android/shaders/liquid_glass.frag',
      );
    } catch (e) {
      debugPrint('LiquidGlass: shader unavailable, falling back to blur ($e)');
    }
  }
}

/// How a Liquid Glass surface bends, tints and lights what is behind it.
///
/// Start from [regular] or [clear] and change what you need with [copyWith].
@immutable
class LiquidGlassSettings {
  /// Creates glass settings.
  const LiquidGlassSettings({
    this.bevel = 22,
    this.refraction = 18,
    this.chroma = 0.12,
    this.frost = 0,
    this.saturation = 1.2,
    this.brightness = 0.02,
    this.tint = const Color(0x0AFFFFFF),
    this.specular = 0.95,
    this.lightAngle = -math.pi * 0.75,
    this.blend = 22,
    this.shadowOpacity = 0.10,
    this.shadowBlur = 14,
    this.shadowOffset = const Offset(0, 4),
  });

  /// Everyday glass for buttons and bars in light mode.
  static const regular = LiquidGlassSettings();

  /// Clearer glass with no tint, used for lenses, in light mode.
  static const clear = LiquidGlassSettings(
    bevel: 18,
    refraction: 15,
    chroma: 0.14,
    frost: 0,
    saturation: 1.15,
    brightness: 0.0,
    tint: Color(0x00FFFFFF),
    specular: 0.9,
    shadowOpacity: 0.12,
    shadowBlur: 18,
    shadowOffset: Offset(0, 6),
  );

  /// [regular] for dark mode.
  static const regularDark = LiquidGlassSettings(
    brightness: -0.02,
    tint: Color(0x1A000000),
    specular: 0.75,
    shadowOpacity: 0.28,
    shadowBlur: 16,
  );

  /// [clear] for dark mode.
  static const clearDark = LiquidGlassSettings(
    bevel: 18,
    refraction: 15,
    chroma: 0.14,
    frost: 0,
    saturation: 1.15,
    brightness: -0.02,
    tint: Color(0x0D000000),
    specular: 0.65,
    shadowOpacity: 0.3,
    shadowBlur: 18,
    shadowOffset: Offset(0, 6),
  );

  static bool _isDark(BuildContext context) =>
      GlassAndroidTheme.brightnessOf(context) == .dark;

  /// The theme's [GlassAndroidThemeData.glass], else [regular] or
  /// [regularDark] for the current brightness.
  static LiquidGlassSettings regularOf(BuildContext context) =>
      GlassAndroidTheme.of(context).glass ??
      (_isDark(context) ? regularDark : regular);

  /// [clear] or [clearDark] for the current brightness.
  static LiquidGlassSettings clearOf(BuildContext context) =>
      _isDark(context) ? clearDark : clear;

  /// Width of the curved edge, in logical pixels.
  final double bevel;

  /// How far the edge bends the background.
  final double refraction;

  /// Color fringing at the edge.
  final double chroma;

  /// Blur of the background. 0 is fully clear.
  final double frost;

  /// Saturation of the background. 1 keeps it unchanged.
  final double saturation;

  /// Added brightness, from -1 to 1.
  final double brightness;

  /// Color mixed over the background by its alpha. Opaque is a solid fill.
  final Color tint;

  /// Strength of the edge highlight.
  final double specular;

  /// Direction the highlight comes from, in radians.
  final double lightAngle;

  /// How smoothly nearby shapes melt together.
  final double blend;

  /// Opacity of the drop shadow.
  final double shadowOpacity;

  /// Blur of the drop shadow.
  final double shadowBlur;

  /// Offset of the drop shadow.
  final Offset shadowOffset;

  /// Returns a copy with the given fields replaced.
  LiquidGlassSettings copyWith({
    double? bevel,
    double? refraction,
    double? chroma,
    double? frost,
    double? saturation,
    double? brightness,
    Color? tint,
    double? specular,
    double? lightAngle,
    double? blend,
    double? shadowOpacity,
    double? shadowBlur,
    Offset? shadowOffset,
  }) {
    return LiquidGlassSettings(
      bevel: bevel ?? this.bevel,
      refraction: refraction ?? this.refraction,
      chroma: chroma ?? this.chroma,
      frost: frost ?? this.frost,
      saturation: saturation ?? this.saturation,
      brightness: brightness ?? this.brightness,
      tint: tint ?? this.tint,
      specular: specular ?? this.specular,
      lightAngle: lightAngle ?? this.lightAngle,
      blend: blend ?? this.blend,
      shadowOpacity: shadowOpacity ?? this.shadowOpacity,
      shadowBlur: shadowBlur ?? this.shadowBlur,
      shadowOffset: shadowOffset ?? this.shadowOffset,
    );
  }

  /// Blends [a] into [b] by [t].
  static LiquidGlassSettings lerp(
    LiquidGlassSettings a,
    LiquidGlassSettings b,
    double t,
  ) {
    double l(double x, double y) => x + (y - x) * t;
    return LiquidGlassSettings(
      bevel: l(a.bevel, b.bevel),
      refraction: l(a.refraction, b.refraction),
      chroma: l(a.chroma, b.chroma),
      frost: l(a.frost, b.frost),
      saturation: l(a.saturation, b.saturation),
      brightness: l(a.brightness, b.brightness),
      tint: Color.lerp(a.tint, b.tint, t)!,
      specular: l(a.specular, b.specular),
      lightAngle: l(a.lightAngle, b.lightAngle),
      blend: l(a.blend, b.blend),
      shadowOpacity: l(a.shadowOpacity, b.shadowOpacity),
      shadowBlur: l(a.shadowBlur, b.shadowBlur),
      shadowOffset: Offset.lerp(a.shadowOffset, b.shadowOffset, t)!,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is LiquidGlassSettings &&
      other.bevel == bevel &&
      other.refraction == refraction &&
      other.chroma == chroma &&
      other.frost == frost &&
      other.saturation == saturation &&
      other.brightness == brightness &&
      other.tint == tint &&
      other.specular == specular &&
      other.lightAngle == lightAngle &&
      other.blend == blend &&
      other.shadowOpacity == shadowOpacity &&
      other.shadowBlur == shadowBlur &&
      other.shadowOffset == shadowOffset;

  @override
  int get hashCode => Object.hash(
    bevel,
    refraction,
    chroma,
    frost,
    saturation,
    brightness,
    tint,
    specular,
    lightAngle,
    blend,
    shadowOpacity,
    shadowBlur,
    shadowOffset,
  );
}

/// A rounded rectangle drawn by [LiquidGlass.shapes].
@immutable
class GlassAndroidShape {
  /// Creates a shape. Without [radius] it is a capsule.
  const GlassAndroidShape(this.rect, [this.radius]);

  /// Position and size inside the [LiquidGlass].
  final Rect rect;

  /// Corner radius.
  final double? radius;

  /// [radius], or half the shortest side.
  double get effectiveRadius => radius ?? rect.shortestSide / 2;

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidShape &&
      other.rect == rect &&
      other.radius == radius;

  @override
  int get hashCode => Object.hash(rect, radius);
}

/// Draws [child] on a Liquid Glass surface that bends what is behind it.
///
/// Use it to build your own glass widgets:
///
/// ```dart
/// LiquidGlass(
///   borderRadius: 24,
///   settings: LiquidGlassSettings.regularOf(context)
///       .copyWith(tint: const Color(0x337C4DFF)),
///   child: const Padding(padding: EdgeInsets.all(16), child: Text('Hi')),
/// )
/// ```
class LiquidGlass extends SingleChildRenderObjectWidget {
  /// Creates a glass surface.
  const LiquidGlass({
    super.key,
    this.borderRadius,
    this.shapes,
    this.settings,
    this.opacity = 1,
    super.child,
  }) : assert(shapes == null || shapes.length <= 4);

  /// Corner radius. By default the glass is a capsule.
  final double? borderRadius;

  /// Up to four shapes that melt together, instead of one rectangle.
  final List<GlassAndroidShape>? shapes;

  /// The glass look. Defaults to [LiquidGlassSettings.regularOf].
  final LiquidGlassSettings? settings;

  /// Fades the glass in and out.
  final double opacity;

  @override
  RenderLiquidGlass createRenderObject(BuildContext context) {
    LiquidGlassShader.load();
    return RenderLiquidGlass(
      borderRadius: borderRadius,
      shapes: shapes,
      settings: settings ?? LiquidGlassSettings.regularOf(context),
      opacity: opacity,
      devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderLiquidGlass renderObject,
  ) {
    renderObject
      ..borderRadius = borderRadius
      ..shapes = shapes
      ..settings = settings ?? LiquidGlassSettings.regularOf(context)
      ..opacity = opacity
      ..devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
  }
}

/// The render object of [LiquidGlass].
class RenderLiquidGlass extends RenderProxyBox {
  /// Creates the render object.
  RenderLiquidGlass({
    this._borderRadius,
    this._shapes,
    required this._settings,
    this._opacity = 1,
    required double devicePixelRatio,
  }) : _dpr = devicePixelRatio;

  double? _borderRadius;
  set borderRadius(double? v) {
    if (v == _borderRadius) return;
    _borderRadius = v;
    markNeedsPaint();
  }

  List<GlassAndroidShape>? _shapes;
  set shapes(List<GlassAndroidShape>? v) {
    if (listEquals(v, _shapes)) return;
    _shapes = v;
    markNeedsPaint();
  }

  LiquidGlassSettings _settings;
  set settings(LiquidGlassSettings v) {
    if (v == _settings) return;
    _settings = v;
    markNeedsPaint();
  }

  double _opacity;
  set opacity(double v) {
    if (v == _opacity) return;
    _opacity = v;
    markNeedsPaint();
  }

  double _dpr;
  set devicePixelRatio(double v) {
    if (v == _dpr) return;
    _dpr = v;
    markNeedsPaint();
  }

  Matrix4? _paintedTransform;
  bool _watching = false;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    LiquidGlassShader._program.addListener(markNeedsPaint);
    _watchTransform();
  }

  @override
  void detach() {
    LiquidGlassShader._program.removeListener(markNeedsPaint);
    super.detach();
  }

  void _watchTransform() {
    if (_watching) return;
    _watching = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _watching = false;
      if (!attached) return;
      final painted = _paintedTransform;
      if (painted != null && getTransformTo(null) != painted) {
        markNeedsPaint();
      }
      _watchTransform();
    });
  }

  final LayerHandle<ContainerLayer> _clip = LayerHandle<ContainerLayer>();
  final LayerHandle<BackdropFilterLayer> _backdrop =
      LayerHandle<BackdropFilterLayer>();

  @override
  bool get alwaysNeedsCompositing => true;

  List<GlassAndroidShape> get _effectiveShapes =>
      _shapes ?? [GlassAndroidShape(Offset.zero & size, _borderRadius)];

  @override
  void dispose() {
    _clip.layer = null;
    _backdrop.layer = null;
    super.dispose();
  }

  Offset _layerOrigin = .zero;

  RenderLiquidGlass? get _ancestorGlass {
    RenderObject? node = parent;
    while (node != null) {
      if (node is RenderLiquidGlass) return node;
      node = node.parent;
    }
    return null;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final shapes = _effectiveShapes.where((s) => !s.rect.isEmpty).toList();
    if (shapes.isEmpty || _opacity <= 0.001) {
      _clip.layer = null;
      super.paint(context, offset);
      return;
    }
    Rect bounds = shapes.first.rect;
    for (final s in shapes.skip(1)) {
      bounds = bounds.expandToInclude(s.rect);
    }
    bounds = bounds.inflate(2);
    _paintShadow(context.canvas, offset, shapes);
    final bool frosted = _settings.frost > 0.05 && shapes.length == 1;
    Rect layerRect = bounds;
    if (frosted) {
      layerRect = shapes.first.rect;
      for (final s in shapes.skip(1)) {
        layerRect = layerRect.expandToInclude(s.rect);
      }
    }
    final ui.ImageFilter? shaderFilter = _buildFilter(
      shapes,
      layerRect,
      frosted,
    );
    final ui.ImageFilter filter =
        shaderFilter ?? ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12);
    void paintContent(PaintingContext ctx, Offset off) {
      if (shaderFilter == null && _settings.tint.a > 0) {
        final paint = Paint()
          ..color = _settings.tint.withValues(
            alpha: _settings.tint.a * _opacity.clamp(0.0, 1.0),
          );
        for (final s in shapes) {
          ctx.canvas.drawRRect(
            .fromRectAndRadius(s.rect.shift(off), .circular(s.effectiveRadius)),
            paint,
          );
        }
      }
      super.paint(ctx, off);
    }

    void painter(PaintingContext ctx, Offset off) {
      final layer = _backdrop.layer ??= BackdropFilterLayer();
      layer.filter = filter;
      ctx.pushLayer(layer, paintContent, off);
    }

    if (!frosted) {
      _clip.layer = context.pushClipRect(
        needsCompositing,
        offset,
        bounds,
        painter,
        oldLayer: _clip.layer is ClipRectLayer
            ? _clip.layer as ClipRectLayer
            : null,
      );
    } else {
      final shape = shapes.first;
      _clip.layer = context.pushClipRRect(
        needsCompositing,
        offset,
        bounds,
        .fromRectAndRadius(shape.rect, .circular(shape.effectiveRadius)),
        painter,
        oldLayer: _clip.layer is ClipRRectLayer
            ? _clip.layer as ClipRRectLayer
            : null,
      );
    }
  }

  void _paintShadow(
    Canvas canvas,
    Offset offset,
    List<GlassAndroidShape> shapes,
  ) {
    final s = _settings;
    final shadowOpacity = s.shadowOpacity * _opacity.clamp(0.0, 1.0);
    if (shadowOpacity <= 0) return;
    final path = Path();
    for (final shape in shapes) {
      path.addRRect(
        .fromRectAndRadius(
          shape.rect.shift(offset),
          .circular(shape.effectiveRadius),
        ),
      );
    }
    final outside = Path()
      ..fillType = .evenOdd
      ..addRect(
        path.getBounds().inflate(s.shadowBlur * 3 + s.shadowOffset.distance),
      )
      ..addPath(path, .zero);
    canvas
      ..save()
      ..clipPath(outside)
      ..drawPath(
        path.shift(s.shadowOffset),
        Paint()
          ..color = .fromRGBO(0, 0, 0, shadowOpacity)
          ..maskFilter = .blur(.normal, s.shadowBlur / 2),
      )
      ..restore();
  }

  ui.ImageFilter? _buildFilter(
    List<GlassAndroidShape> shapes,
    Rect bounds,
    bool frosted,
  ) {
    final program = LiquidGlassShader.program;
    if (program == null) return null;
    final Matrix4 m = getTransformTo(null);
    _paintedTransform = m;
    final double scale = math.sqrt(
      m.storage[0] * m.storage[0] + m.storage[1] * m.storage[1],
    );
    final Offset screenOrigin = MatrixUtils.transformPoint(m, .zero) * _dpr;
    final double k = scale * _dpr;
    final s = _settings;
    final Offset parentLayer = _ancestorGlass?._layerOrigin ?? Offset.zero;
    final Offset origin = screenOrigin - parentLayer;
    final Offset myLayer = MatrixUtils.transformPoint(m, bounds.topLeft) * _dpr;
    _layerOrigin = Offset(math.max(myLayer.dx, 0), math.max(myLayer.dy, 0));
    final shader = program.fragmentShader();
    var i = 2;
    void f(double v) => shader.setFloat(i++, v);
    f(origin.dx);
    f(origin.dy);
    for (var j = 0; j < 4; j++) {
      final shape = j < shapes.length ? shapes[j] : shapes.first;
      f(shape.rect.center.dx * k);
      f(shape.rect.center.dy * k);
      f(shape.rect.width / 2 * k);
      f(shape.rect.height / 2 * k);
    }
    for (var j = 0; j < 4; j++) {
      final shape = j < shapes.length ? shapes[j] : shapes.first;
      f(shape.effectiveRadius * k);
    }
    final double minHalf = shapes
        .map((e) => e.rect.shortestSide / 2)
        .reduce(math.min);
    final double bevel = math.min(s.bevel, minHalf * 0.9);
    final double refraction = s.refraction * (bevel / math.max(s.bevel, 1));
    f(shapes.length.toDouble());
    f(s.blend * k);
    f(bevel * k);
    f(refraction * k);
    f(s.chroma);
    f(frosted ? 0 : s.frost * k);
    f(s.tint.r);
    f(s.tint.g);
    f(s.tint.b);
    f(s.tint.a);
    f(math.cos(s.lightAngle));
    f(math.sin(s.lightAngle));
    f(s.specular);
    f(s.saturation);
    f(k);
    f(s.brightness);
    f(_opacity.clamp(0.0, 1.0));
    final lens = ui.ImageFilter.shader(shader, filterQuality: .low);
    if (!frosted) return lens;
    final sigma = s.frost * k * 0.8;
    return .compose(
      outer: lens,
      inner: .blur(sigmaX: sigma, sigmaY: sigma, tileMode: .mirror),
    );
  }
}
