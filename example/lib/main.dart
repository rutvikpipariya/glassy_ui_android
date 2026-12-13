import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

import 'package:glassy_ui_android/glassy_ui_android.dart';
import 'package:glassy_ui_android_example/demo/components_demo.dart';
import 'package:glassy_ui_android_example/demo/customize_demo.dart';
import 'package:glassy_ui_android_example/demo/merge_playground.dart';

void main() => runApp(const GlassAndroidDemoApp());

class GlassAndroidDemoApp extends StatelessWidget {
  const GlassAndroidDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(primaryColor: CupertinoColors.systemBlue),
      builder: (context, child) => GlassAndroidTheme(child: child!),
      home: const GlassAndroidDemoPage(),
    );
  }
}

class GlassAndroidDemoPage extends StatefulWidget {
  const GlassAndroidDemoPage({super.key});

  @override
  State<GlassAndroidDemoPage> createState() => _GlassDemoPageState();
}

class _GlassDemoPageState extends State<GlassAndroidDemoPage> {
  final _scroll = ScrollController();
  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  int _tab = 0;
  double _brightness = 0.62;
  double _volume = 0.35;
  bool _wifi = true;
  bool _bluetooth = false;

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context);
    final palette = GlassAndroidPalette.of(context);
    final dark = palette == .dark;
    final bg = palette.background;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? .light : .dark,
      child: ColoredBox(
        color: bg,
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scroll,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: .fromLTRB(16, pad.top + 56, 16, pad.bottom + 110),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const Text(
                    'Liquid Glass',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: .w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                  Text(
                    'Pure Flutter · refraction · specular · morphing',
                    style: TextStyle(
                      fontSize: 15,
                      color: palette.secondaryLabel,
                    ),
                  ),
                  const SizedBox(height: 14),
                  GlassAndroidButton(
                    label: 'All components',
                    icon: CupertinoIcons.square_grid_2x2,
                    variant: .borderedProminent,
                    onPressed: () => Navigator.push(
                      context,
                      CupertinoPageRoute<void>(
                        builder: (_) => const ComponentsDemo(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  GlassAndroidButton(
                    label: 'Customize',
                    icon: CupertinoIcons.paintbrush,
                    variant: .glassProminent,
                    onPressed: () => Navigator.push(
                      context,
                      CupertinoPageRoute<void>(
                        builder: (_) => const CustomizeDemo(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const _SectionTitle('Home Screen'),
                  const _HomeScreenCard(),
                  const SizedBox(height: 26),
                  const _SectionTitle('Control Center'),
                  _ControlsCard(
                    brightness: _brightness,
                    volume: _volume,
                    wifi: _wifi,
                    bluetooth: _bluetooth,
                    onBrightness: (v) => setState(() => _brightness = v),
                    onVolume: (v) => setState(() => _volume = v),
                    onWifi: (v) => setState(() => _wifi = v),
                    onBluetooth: (v) => setState(() => _bluetooth = v),
                  ),
                  const SizedBox(height: 26),
                  const _SectionTitle('Buttons'),
                  const _ButtonsCard(),
                  const SizedBox(height: 26),
                  const _SectionTitle('Liquid morphing — drag the drops'),
                  ClipRRect(
                    borderRadius: .circular(30),
                    child: const Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: WallpaperPainter(seed: 2),
                          ),
                        ),
                        Positioned.fill(child: _StripedText()),
                        MergePlayground(height: 260),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  const _SectionTitle('Photos'),
                  const _PhotoGrid(),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: pad.top + 64,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomCenter,
                      colors: [
                        bg.withValues(alpha: 0.95),
                        bg.withValues(alpha: 0.7),
                        bg.withValues(alpha: 0),
                      ],
                      stops: const [0, 0.55, 1],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: pad.top + 4,
              left: 16,
              child: const GlassAndroidIconButton(
                onPressed: _noopPressed,
                icon: CupertinoIcons.chevron_back,
                iconSize: 20,
              ),
            ),
            Positioned(
              top: pad.top + 4,
              right: 16,
              child: const GlassAndroidButtonGroup(
                icons: [
                  CupertinoIcons.square_arrow_up,
                  CupertinoIcons.ellipsis,
                ],
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: math.max(pad.bottom - 10, 12),
              child: Row(
                children: [
                  Expanded(
                    child: GlassAndroidTabBar(
                      selectedIndex: _tab,
                      onChanged: (i) => setState(() => _tab = i),
                      items: const [
                        GlassAndroidTabItem(CupertinoIcons.house_fill, 'Home'),
                        GlassAndroidTabItem(
                          CupertinoIcons.square_grid_2x2_fill,
                          'Browse',
                        ),
                        GlassAndroidTabItem(
                          CupertinoIcons.play_circle_fill,
                          'Videos',
                        ),
                        GlassAndroidTabItem(
                          CupertinoIcons.person_crop_circle_fill,
                          'Profile',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  const GlassAndroidIconButton(
                    onPressed: _noopPressed,
                    icon: CupertinoIcons.search,
                    size: 62,
                    iconSize: 23,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .only(left: 4, bottom: 10),
    child: Text(text, style: const TextStyle(fontSize: 20, fontWeight: .w700)),
  );
}

const _clearWidgetGlass = LiquidGlassSettings(
  bevel: 20,
  refraction: 14,
  brightness: 0.03,
  tint: Color(0x0FFFFFFF),
  shadowOpacity: 0.12,
  shadowBlur: 20,
  shadowOffset: Offset(0, 6),
);

const _white = Color(0xFFFFFFFF);
const _shadowed = [
  Shadow(color: Color(0x40000000), blurRadius: 6, offset: Offset(0, 1)),
];

class _HomeScreenCard extends StatelessWidget {
  const _HomeScreenCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: .circular(38),
      child: SizedBox(
        height: 560,
        child: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: WallpaperPainter(seed: 1)),
            ),
            const Positioned(
              left: 18,
              right: 18,
              top: 20,
              child: Row(
                children: [
                  Expanded(
                    child: AspectRatio(aspectRatio: 1, child: _WeatherWidget()),
                  ),
                  SizedBox(width: 18),
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: _CalendarWidget(),
                    ),
                  ),
                ],
              ),
            ),
            const Positioned(
              left: 18,
              right: 18,
              top: 214,
              child: Column(
                children: [
                  _AppRow(
                    apps: [
                      _App('Camera', CupertinoIcons.camera_fill, [
                        Color(0xFF8E8E93),
                        Color(0xFF3A3A3C),
                      ]),
                      _App('Photos', CupertinoIcons.photo_fill, [
                        Color(0xFFFFD54F),
                        Color(0xFFFF7043),
                      ]),
                      _App('Music', CupertinoIcons.music_note_2, [
                        Color(0xFFFF6A88),
                        Color(0xFFFF2D55),
                      ]),
                      _App('Maps', CupertinoIcons.location_fill, [
                        Color(0xFF5BE584),
                        Color(0xFF1EA7FD),
                      ]),
                    ],
                  ),
                  SizedBox(height: 18),
                  _AppRow(
                    apps: [
                      _App('Weather', CupertinoIcons.cloud_sun_fill, [
                        Color(0xFF4FC3F7),
                        Color(0xFF1565C0),
                      ]),
                      _App('Compass', CupertinoIcons.compass_fill, [
                        Color(0xFF424242),
                        Color(0xFF000000),
                      ]),
                      _App('Health', CupertinoIcons.heart_fill, [
                        Color(0xFFFFFFFF),
                        Color(0xFFF2F2F7),
                      ], fg: Color(0xFFFF2D55)),
                      _App('Alerts', CupertinoIcons.bell_fill, [
                        Color(0xFFFF5E3A),
                        Color(0xFFFF2A68),
                      ]),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 116,
              child: Center(
                child: SizedBox(
                  height: 30,
                  width: 70,
                  child: LiquidGlass(
                    settings: _clearWidgetGlass.copyWith(
                      bevel: 10,
                      refraction: 6,
                      shadowOpacity: 0.06,
                    ),
                    child: const Row(
                      mainAxisAlignment: .center,
                      children: [
                        Icon(CupertinoIcons.search, size: 13, color: _white),
                        SizedBox(width: 4),
                        Text(
                          'Search',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: .w600,
                            color: _white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              height: 96,
              child: LiquidGlass(
                borderRadius: 32,
                settings: _clearWidgetGlass.copyWith(
                  tint: const Color(0x14FFFFFF),
                ),
                child: const Padding(
                  padding: .symmetric(horizontal: 8),
                  child: _AppRow(
                    showLabels: false,
                    apps: [
                      _App('Phone', CupertinoIcons.phone_fill, [
                        Color(0xFF65F08B),
                        Color(0xFF1DC33F),
                      ]),
                      _App('Safari', CupertinoIcons.compass_fill, [
                        Color(0xFFFFFFFF),
                        Color(0xFFE6E6EB),
                      ], fg: Color(0xFF0A84FF)),
                      _App('Messages', CupertinoIcons.chat_bubble_fill, [
                        Color(0xFF65F08B),
                        Color(0xFF1DC33F),
                      ]),
                      _App('Mail', CupertinoIcons.mail_solid, [
                        Color(0xFF55C1FF),
                        Color(0xFF1A73F0),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherWidget extends StatelessWidget {
  const _WeatherWidget();

  @override
  Widget build(BuildContext context) {
    return const LiquidGlass(
      borderRadius: 26,
      settings: _clearWidgetGlass,
      child: Padding(
        padding: .all(16),
        child: FittedBox(
          alignment: .topLeft,
          child: SizedBox.square(
            dimension: 140,
            child: DefaultTextStyle(
              style: TextStyle(
                color: _white,
                shadows: _shadowed,
                fontWeight: .w600,
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    children: [
                      Text('Cupertino', style: TextStyle(fontSize: 15)),
                      SizedBox(width: 3),
                      Icon(
                        CupertinoIcons.location_fill,
                        size: 11,
                        color: _white,
                        shadows: _shadowed,
                      ),
                    ],
                  ),
                  Text(
                    '72°',
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: .w300,
                      height: 1.1,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    CupertinoIcons.sun_max_fill,
                    size: 18,
                    color: Color(0xFFFFD60A),
                    shadows: _shadowed,
                  ),
                  SizedBox(height: 2),
                  Text('Sunny', style: TextStyle(fontSize: 13)),
                  Text('H:78°  L:61°', style: TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CalendarWidget extends StatelessWidget {
  const _CalendarWidget();

  @override
  Widget build(BuildContext context) {
    return const LiquidGlass(
      borderRadius: 26,
      settings: _clearWidgetGlass,
      child: Padding(
        padding: .all(16),
        child: FittedBox(
          alignment: .topLeft,
          child: SizedBox.square(
            dimension: 140,
            child: DefaultTextStyle(
              style: TextStyle(
                color: _white,
                shadows: _shadowed,
                fontWeight: .w600,
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'SUNDAY',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFFFF6B6B),
                      letterSpacing: 0.4,
                    ),
                  ),
                  Text(
                    '13',
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: .w300,
                      height: 1.05,
                    ),
                  ),
                  Spacer(),
                  _Event(
                    'Design review',
                    '10:00 – 11:00 AM',
                    Color(0xFFFFD60A),
                  ),
                  SizedBox(height: 6),
                  _Event('Gym', '6:30 PM', Color(0xFF64D2FF)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Event extends StatelessWidget {
  const _Event(this.title, this.time, this.color);
  final String title, time;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 28,
          decoration: BoxDecoration(color: color, borderRadius: .circular(2)),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 12),
                overflow: .ellipsis,
              ),
              Text(
                time,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xD9FFFFFF),
                  fontWeight: .w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _App {
  const _App(this.name, this.icon, this.colors, {this.fg = _white});
  final String name;
  final IconData icon;
  final List<Color> colors;
  final Color fg;
}

class _AppRow extends StatelessWidget {
  const _AppRow({required this.apps, this.showLabels = true});
  final List<_App> apps;
  final bool showLabels;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        for (final app in apps)
          SizedBox(
            width: 72,
            child: Column(
              mainAxisSize: .min,
              children: [
                Container(
                  width: 62,
                  height: 62,
                  decoration: ShapeDecoration(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: .circular(16),
                    ),
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomCenter,
                      colors: app.colors,
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x26000000),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(app.icon, size: 32, color: app.fg),
                ),
                if (showLabels) ...[
                  const SizedBox(height: 5),
                  Text(
                    app.name,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _white,
                      fontWeight: .w500,
                      shadows: _shadowed,
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _ControlsCard extends StatelessWidget {
  const _ControlsCard({
    required this.brightness,
    required this.volume,
    required this.wifi,
    required this.bluetooth,
    required this.onBrightness,
    required this.onVolume,
    required this.onWifi,
    required this.onBluetooth,
  });

  final double brightness, volume;
  final bool wifi, bluetooth;
  final ValueChanged<double> onBrightness, onVolume;
  final ValueChanged<bool> onWifi, onBluetooth;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: .circular(30),
      child: Stack(
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: WallpaperPainter(seed: 3)),
          ),
          Padding(
            padding: const .all(16),
            child: LiquidGlass(
              borderRadius: 28,
              settings: LiquidGlassSettings.regularOf(context).copyWith(
                tint: GlassAndroidPalette.of(context) == .dark
                    ? const Color(0x33000000)
                    : const Color(0x1FFFFFFF),
              ),
              child: Padding(
                padding: const .fromLTRB(18, 10, 18, 10),
                child: Column(
                  children: [
                    _Row(
                      icon: CupertinoIcons.sun_max_fill,
                      label: 'Brightness',
                      child: GlassAndroidSlider(
                        value: brightness,
                        onChanged: onBrightness,
                      ),
                    ),
                    _Row(
                      icon: CupertinoIcons.music_note_2,
                      label: 'Volume',
                      child: GlassAndroidSlider(
                        value: volume,
                        onChanged: onVolume,
                      ),
                    ),
                    _Row(
                      icon: CupertinoIcons.sparkles,
                      label: 'Wi‑Fi',
                      trailing: GlassAndroidSwitch(
                        value: wifi,
                        onChanged: onWifi,
                      ),
                    ),
                    _Row(
                      icon: CupertinoIcons.bell_fill,
                      label: 'Bluetooth',
                      trailing: GlassAndroidSwitch(
                        value: bluetooth,
                        onChanged: onBluetooth,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.label,
    this.child,
    this.trailing,
  });
  final IconData icon;
  final String label;
  final Widget? child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final title = Row(
      children: [
        Icon(icon, size: 18, color: GlassAndroidPalette.of(context).label),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(fontSize: 17, letterSpacing: -0.4)),
        const Spacer(),
        ?trailing,
      ],
    );
    return Padding(
      padding: const .symmetric(vertical: 8),
      child: child == null ? title : Column(children: [title, child!]),
    );
  }
}

class _ButtonsCard extends StatelessWidget {
  const _ButtonsCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: .circular(30),
      child: const Stack(
        children: [
          Positioned.fill(child: _PhotoBackdrop()),
          Padding(
            padding: .symmetric(horizontal: 16, vertical: 26),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    GlassAndroidIconButton(
                      onPressed: _noopPressed,
                      icon: CupertinoIcons.backward_fill,
                      size: 56,
                      iconSize: 22,
                    ),
                    GlassAndroidIconButton(
                      onPressed: _noopPressed,
                      icon: CupertinoIcons.play_fill,
                      size: 72,
                      iconSize: 30,
                    ),
                    GlassAndroidIconButton(
                      onPressed: _noopPressed,
                      icon: CupertinoIcons.forward_fill,
                      size: 56,
                      iconSize: 22,
                    ),
                    GlassAndroidIconButton(
                      onPressed: _noopPressed,
                      icon: CupertinoIcons.heart_fill,
                      size: 56,
                      iconSize: 22,
                      color: Color(0xFFFF2D55),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    GlassAndroidTextButton(
                      onPressed: _noopPressed,
                      label: 'Cancel',
                    ),
                    GlassAndroidButtonGroup(
                      icons: [
                        CupertinoIcons.plus,
                        CupertinoIcons.calendar,
                        CupertinoIcons.ellipsis,
                      ],
                    ),
                    GlassAndroidTextButton(
                      onPressed: _noopPressed,
                      label: 'Done',
                      prominent: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoBackdrop extends StatelessWidget {
  const _PhotoBackdrop();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      fit: .expand,
      children: [
        CustomPaint(painter: WallpaperPainter(seed: 4)),
        _StripedText(color: Color(0x66FFFFFF)),
      ],
    );
  }
}

class _StripedText extends StatelessWidget {
  const _StripedText({this.color = const Color(0x8CFFFFFF)});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ClipRect(
        child: OverflowBox(
          alignment: .topLeft,
          maxHeight: .infinity,
          child: Column(
            children: [
              for (var i = 0; i < 16; i++)
                Text(
                  'LIQUID GLASS  ·  REFRACTION  ·  LIGHT  ·  LIQUID GLASS  ·  REFRACTION',
                  maxLines: 1,
                  overflow: .clip,
                  softWrap: false,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: .w800,
                    color: color,
                    letterSpacing: 1.5,
                    height: 1.45,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhotoGrid extends StatelessWidget {
  const _PhotoGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      padding: .zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 3,
      crossAxisSpacing: 3,
      addRepaintBoundaries: false,
      children: [
        for (var i = 0; i < 18; i++)
          ClipRRect(
            borderRadius: .circular(4),
            child: CustomPaint(painter: WallpaperPainter(seed: 10 + i)),
          ),
      ],
    );
  }
}

class WallpaperPainter extends CustomPainter {
  const WallpaperPainter({required this.seed});
  final int seed;

  static const _palettes = [
    [
      Color(0xFF0B1E5B),
      Color(0xFF3A1C71),
      Color(0xFFD76D77),
      Color(0xFFFFAF7B),
      Color(0xFF00C6FF),
    ],
    [
      Color(0xFF0F2027),
      Color(0xFF2C5364),
      Color(0xFF00F5A0),
      Color(0xFF00D9F5),
      Color(0xFFFFE259),
    ],
    [
      Color(0xFF1A2980),
      Color(0xFF26D0CE),
      Color(0xFFFF512F),
      Color(0xFFF09819),
      Color(0xFFDD2476),
    ],
    [
      Color(0xFF23074D),
      Color(0xFFCC5333),
      Color(0xFFFDC830),
      Color(0xFF8E2DE2),
      Color(0xFF4A00E0),
    ],
    [
      Color(0xFF134E5E),
      Color(0xFF71B280),
      Color(0xFFFF9966),
      Color(0xFFFF5E62),
      Color(0xFF36D1DC),
    ],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(seed * 7919);
    final p = _palettes[seed % _palettes.length];
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: .topLeft,
          end: .bottomRight,
          colors: [p[0], p[1], p[2]],
        ).createShader(rect),
    );
    for (var i = 0; i < 6; i++) {
      final c = Offset(
        rnd.nextDouble() * size.width,
        rnd.nextDouble() * size.height,
      );
      final r = size.shortestSide * (0.25 + rnd.nextDouble() * 0.45);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              p[2 + i % 3].withValues(alpha: 0.85),
              p[2 + i % 3].withValues(alpha: 0),
            ],
          ).createShader(.fromCircle(center: c, radius: r)),
      );
    }
    final wave = Paint()
      ..style = .stroke
      ..strokeWidth = size.shortestSide * 0.012
      ..color = const Color(0x55FFFFFF);
    for (var j = 0; j < 7; j++) {
      final path = Path();
      final y0 = size.height * (0.1 + j * 0.14);
      final amp = size.height * 0.04;
      final ph = rnd.nextDouble() * math.pi * 2;
      for (double x = 0; x <= size.width; x += 4) {
        final y = y0 + math.sin(x / size.width * math.pi * 2.2 + ph) * amp;
        x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      canvas.drawPath(path, wave);
    }
    for (var k = 0; k < 10; k++) {
      final c = Offset(
        rnd.nextDouble() * size.width,
        rnd.nextDouble() * size.height,
      );
      canvas.drawCircle(
        c,
        size.shortestSide * (0.01 + rnd.nextDouble() * 0.025),
        Paint()..color = const Color(0x66FFFFFF),
      );
    }
  }

  @override
  bool shouldRepaint(WallpaperPainter old) => old.seed != seed;
}

void _noopPressed() {}
