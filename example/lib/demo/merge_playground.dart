import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:glassy_ui_android/glassy_ui_android.dart';

class MergePlayground extends StatefulWidget {
  const MergePlayground({super.key, required this.height});
  final double height;

  @override
  State<MergePlayground> createState() => _MergePlaygroundState();
}

class _MergePlaygroundState extends State<MergePlayground> {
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
