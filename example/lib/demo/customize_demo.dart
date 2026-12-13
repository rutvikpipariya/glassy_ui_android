import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:glassy_ui_android/glassy_ui_android.dart';

const _swatches = [
  Color(0xFF0088FF),
  Color(0xFF7C4DFF),
  Color(0xFFFF2D55),
  Color(0xFFFF9500),
  Color(0xFF34C759),
  Color(0xFF111111),
];

class CustomizeDemo extends StatefulWidget {
  const CustomizeDemo({super.key});

  @override
  State<CustomizeDemo> createState() => _CustomizeDemoState();
}

class _CustomizeDemoState extends State<CustomizeDemo> {
  Color _accent = _swatches[1];
  Color _segmentFill = _swatches[1];
  Color _buttonFill = _swatches[1];
  bool _dark = false;
  bool _serif = false;
  bool _solidButtons = true;
  int _segment = 0;
  int _tab = 0;
  bool _switch = true;
  double _slider = 0.4;

  GlassAndroidThemeData get _theme => GlassAndroidThemeData(
    brightness: _dark ? .dark : .light,
    accentColor: _accent,
    textStyle: TextStyle(fontFamily: _serif ? 'serif' : null),
    button: GlassAndroidButtonStyle(
      backgroundColor: _solidButtons ? _buttonFill : null,
      foregroundColor: _solidButtons ? const Color(0xFFFFFFFF) : null,
    ),
    segmentedControl: GlassAndroidSegmentedControlStyle(
      selectedColor: _segmentFill,
      selectedForegroundColor: const Color(0xFFFFFFFF),
      unselectedForegroundColor: _dark
          ? const Color(0x99FFFFFF)
          : const Color(0x99000000),
    ),
    tabBar: GlassAndroidTabBarStyle(
      selectedColor: _accent,
      indicatorColor: _accent.withValues(alpha: 0.16),
    ),
    switchStyle: GlassAndroidSwitchStyle(activeTrackColor: _accent),
    dialog: GlassAndroidDialogStyle(
      titleStyle: const TextStyle(fontSize: 20),
      defaultActionColor: _accent,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return GlassAndroidTheme(
      data: _theme,
      child: Builder(
        builder: (context) => GlassAndroidScaffold(
          title: 'Customize',
          children: [
            GlassAndroidListSection(
              header: 'Theme',
              children: [
                _ColorRow(
                  title: 'Accent',
                  value: _accent,
                  onChanged: (c) => setState(() => _accent = c),
                ),
                _ColorRow(
                  title: 'Selected segment',
                  value: _segmentFill,
                  onChanged: (c) => setState(() => _segmentFill = c),
                ),
                _ColorRow(
                  title: 'Button background',
                  value: _buttonFill,
                  onChanged: (c) => setState(() => _buttonFill = c),
                ),
                GlassAndroidListTile(
                  title: 'Solid buttons',
                  trailing: GlassAndroidSwitch(
                    value: _solidButtons,
                    onChanged: (v) => setState(() => _solidButtons = v),
                  ),
                ),
                GlassAndroidListTile(
                  title: 'Dark mode',
                  trailing: GlassAndroidSwitch(
                    value: _dark,
                    onChanged: (v) => setState(() => _dark = v),
                  ),
                ),
                GlassAndroidListTile(
                  title: 'Serif font',
                  trailing: GlassAndroidSwitch(
                    value: _serif,
                    onChanged: (v) => setState(() => _serif = v),
                  ),
                ),
              ],
            ),
            GlassAndroidListSection(
              header: 'Preview',
              footer:
                  'Everything above comes from one GlassAndroidThemeData. '
                  'The orange button and the green segments below use their '
                  'own style: and win over the theme.',
              children: [
                Padding(
                  padding: const .all(16),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    spacing: 14,
                    children: [
                      GlassAndroidSegmentedControl(
                        items: const ['Day', 'Week', 'Month'],
                        selectedIndex: _segment,
                        onChanged: (i) => setState(() => _segment = i),
                      ),
                      GlassAndroidSegmentedControl(
                        items: const ['List', 'Grid'],
                        selectedIndex: _segment % 2,
                        onChanged: (i) => setState(() => _segment = i),
                        style: const GlassAndroidSegmentedControlStyle(
                          selectedColor: Color(0xFF34C759),
                          selectedTextStyle: TextStyle(fontWeight: .w800),
                          borderRadius: 10,
                        ),
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Expanded(
                            child: GlassAndroidButton(
                              label: 'Theme',
                              expand: true,
                              onPressed: () => _alert(context),
                            ),
                          ),
                          Expanded(
                            child: GlassAndroidButton(
                              label: 'Own style',
                              icon: CupertinoIcons.star_fill,
                              expand: true,
                              onPressed: () => showGlassAndroidToast(
                                context,
                                'Styled toast',
                                icon: CupertinoIcons.star_fill,
                                style: const GlassAndroidToastStyle(
                                  backgroundColor: Color(0xCCFF9500),
                                  foregroundColor: Color(0xFFFFFFFF),
                                ),
                              ),
                              style: const GlassAndroidButtonStyle(
                                backgroundColor: Color(0xFFFF9500),
                                foregroundColor: Color(0xFFFFFFFF),
                                borderRadius: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      GlassAndroidSlider(
                        value: _slider,
                        onChanged: (v) => setState(() => _slider = v),
                      ),
                      Row(
                        children: [
                          GlassAndroidSwitch(
                            value: _switch,
                            onChanged: (v) => setState(() => _switch = v),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: GlassAndroidProgressBar(value: 0.65),
                          ),
                        ],
                      ),
                      GlassAndroidTabBar(
                        items: const [
                          GlassAndroidTabItem(CupertinoIcons.house, 'Home'),
                          GlassAndroidTabItem(CupertinoIcons.search, 'Search'),
                          GlassAndroidTabItem(CupertinoIcons.person, 'Profile'),
                        ],
                        selectedIndex: _tab,
                        onChanged: (i) => setState(() => _tab = i),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _alert(BuildContext context) => showGlassAndroidAlert(
    context: context,
    title: 'Themed alert',
    message: 'Title size and the default action color come from the theme.',
    actions: const [
      GlassAndroidAlertAction(label: 'Cancel'),
      GlassAndroidAlertAction(label: 'OK', isDefault: true),
    ],
  );
}

class _ColorRow extends StatelessWidget {
  const _ColorRow({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final Color value;
  final ValueChanged<Color> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .fromLTRB(16, 10, 16, 12),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 8,
        children: [
          Text(
            title,
            style: TextStyle(color: GlassAndroidPalette.of(context).label),
          ),
          Row(
            spacing: 10,
            children: [
              for (final c in _swatches)
                GestureDetector(
                  onTap: () => onChanged(c),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: c,
                      shape: .circle,
                      border: .all(
                        color: c == value
                            ? GlassAndroidPalette.of(context).label
                            : const Color(0x00000000),
                        width: 2.5,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
