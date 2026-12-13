import 'dart:async';
import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/glassy_ui_android.dart';

class ComponentsDemo extends StatelessWidget {
  const ComponentsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassAndroidTabScaffold(
      items: const [
        GlassAndroidTabItem(CupertinoIcons.slider_horizontal_3, 'Controls'),
        GlassAndroidTabItem(CupertinoIcons.square_stack_3d_up_fill, 'Overlays'),
        GlassAndroidTabItem(CupertinoIcons.list_bullet, 'Lists'),
        GlassAndroidTabItem(CupertinoIcons.rectangle_3_offgrid_fill, 'Bars'),
      ],
      trailingAction: GlassAndroidIconButton(
        icon: CupertinoIcons.search,
        size: 62,
        iconSize: 23,
        onPressed: () => Navigator.push(
          context,
          CupertinoPageRoute<void>(builder: (_) => const _SearchDemo()),
        ),
      ),
      builder: (context, index) => switch (index) {
        0 => const _ControlsDemo(),
        1 => const _OverlaysDemo(),
        2 => const _ListsDemo(),
        _ => const _BarsDemo(),
      },
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.child);

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .only(bottom: 26),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const .only(left: 4, bottom: 10),
            child: Text(
              title,
              style: _headline(context).copyWith(fontSize: 20),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _ControlsDemo extends StatefulWidget {
  const _ControlsDemo();

  @override
  State<_ControlsDemo> createState() => _ControlsDemoState();
}

class _ControlsDemoState extends State<_ControlsDemo> {
  int _segment = 0;
  int _segment2 = 1;
  bool _switch = true;
  double _slider = 0.4;
  double _stepper = 3;
  bool _check = true;
  bool _check2 = false;
  String _radio = 'Small';
  int _page = 1;
  final _name = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    return GlassAndroidScaffold(
      backdrop: const _Wallpaper(),
      title: 'Controls',
      children: [
        const _Section(
          'Buttons',
          Column(
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  GlassAndroidButton(label: 'Glass', onPressed: _noop),
                  GlassAndroidButton(
                    label: 'Prominent',
                    variant: .glassProminent,
                    onPressed: _noop,
                  ),
                  GlassAndroidButton(
                    label: 'Share',
                    icon: CupertinoIcons.square_arrow_up,
                    onPressed: _noop,
                  ),
                  GlassAndroidButton(onPressed: null, label: 'Disabled'),
                ],
              ),
              SizedBox(height: 14),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  GlassAndroidIconButton(
                    onPressed: _noopPressed,
                    icon: CupertinoIcons.backward_fill,
                  ),
                  GlassAndroidIconButton(
                    onPressed: _noopPressed,
                    icon: CupertinoIcons.play_fill,
                    size: 60,
                    iconSize: 26,
                  ),
                  GlassAndroidIconButton(
                    onPressed: _noopPressed,
                    icon: CupertinoIcons.forward_fill,
                  ),
                  GlassAndroidButtonGroup(
                    icons: [CupertinoIcons.plus, CupertinoIcons.ellipsis],
                  ),
                ],
              ),
              SizedBox(height: 14),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  GlassAndroidTextButton(
                    onPressed: _noopPressed,
                    label: 'Cancel',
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
        const _Section(
          'Button styles',
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: .center,
            children: [
              GlassAndroidButton(
                label: 'Bordered',
                variant: .bordered,
                onPressed: _noop,
              ),
              GlassAndroidButton(
                label: 'Filled',
                variant: .borderedProminent,
                onPressed: _noop,
              ),
              GlassAndroidButton(
                label: 'Plain',
                variant: .plain,
                onPressed: _noop,
              ),
              GlassAndroidButton(
                label: 'Delete',
                variant: .bordered,
                destructive: true,
                icon: CupertinoIcons.trash,
                onPressed: _noop,
              ),
              GlassAndroidButton(
                label: 'Small',
                variant: .bordered,
                size: .small,
                onPressed: _noop,
              ),
              GlassAndroidButton(
                label: 'Continue',
                variant: .borderedProminent,
                size: .large,
                expand: true,
                onPressed: _noop,
              ),
            ],
          ),
        ),
        _Section(
          'Segmented control',
          Column(
            children: [
              GlassAndroidSegmentedControl(
                items: const ['Day', 'Week', 'Month', 'Year'],
                selectedIndex: _segment,
                onChanged: (i) => setState(() => _segment = i),
              ),
              const SizedBox(height: 12),
              GlassAndroidSegmentedControl(
                items: const ['List', 'Grid'],
                selectedIndex: _segment2,
                onChanged: (i) => setState(() => _segment2 = i),
              ),
            ],
          ),
        ),
        _Section(
          'Switch, slider and stepper',
          GlassAndroidListSection(
            glass: true,
            margin: .zero,
            children: [
              GlassAndroidListTile(
                title: 'Notifications',
                trailing: GlassAndroidSwitch(
                  value: _switch,
                  onChanged: (v) => setState(() => _switch = v),
                ),
              ),
              Padding(
                padding: const .symmetric(horizontal: 16, vertical: 4),
                child: GlassAndroidSlider(
                  value: _slider,
                  onChanged: (v) => setState(() => _slider = v),
                ),
              ),
              GlassAndroidListTile(
                title: 'Quantity',
                additionalInfo: _stepper.toStringAsFixed(0),
                trailing: GlassAndroidStepper(
                  value: _stepper,
                  min: 0,
                  max: 10,
                  onChanged: (v) => setState(() => _stepper = v),
                ),
              ),
            ],
          ),
        ),
        _Section(
          'Checkbox and radio',
          GlassAndroidListSection(
            glass: true,
            margin: .zero,
            children: [
              GlassAndroidListTile(
                title: 'Buy groceries',
                leading: GlassAndroidCheckbox(
                  value: _check,
                  onChanged: (v) => setState(() => _check = v),
                ),
                onTap: () => setState(() => _check = !_check),
                showChevron: false,
              ),
              GlassAndroidListTile(
                title: 'Call the bank',
                leading: GlassAndroidCheckbox(
                  value: _check2,
                  color: palette.warning,
                  onChanged: (v) => setState(() => _check2 = v),
                ),
                onTap: () => setState(() => _check2 = !_check2),
                showChevron: false,
              ),
              for (final size in const ['Small', 'Medium', 'Large'])
                GlassAndroidListTile(
                  title: size,
                  leading: GlassAndroidRadio<String>(
                    value: size,
                    groupValue: _radio,
                    onChanged: (v) => setState(() => _radio = v),
                  ),
                  onTap: () => setState(() => _radio = size),
                  showChevron: false,
                ),
            ],
          ),
        ),
        _Section(
          'Text fields',
          Column(
            children: [
              GlassAndroidTextField(
                controller: _name,
                placeholder: 'Name',
                icon: CupertinoIcons.person,
                textInputAction: .next,
              ),
              const SizedBox(height: 12),
              GlassAndroidTextField(
                controller: _password,
                placeholder: 'Password',
                icon: CupertinoIcons.lock,
                obscureText: true,
              ),
              const SizedBox(height: 12),
              const GlassAndroidSearchBar(),
            ],
          ),
        ),
        _Section(
          'Progress, page control and badge',
          Column(
            children: [
              GlassAndroidProgressBar(value: _slider),
              const SizedBox(height: 18),
              GlassAndroidPageControl(
                count: 5,
                index: _page,
                onChanged: (i) => setState(() => _page = i),
              ),
              const SizedBox(height: 18),
              const Row(
                mainAxisAlignment: .spaceEvenly,
                children: [
                  GlassAndroidBadge(
                    count: 3,
                    child: GlassAndroidIconButton(
                      onPressed: _noopPressed,
                      icon: CupertinoIcons.bell_fill,
                    ),
                  ),
                  GlassAndroidBadge(
                    count: 128,
                    child: GlassAndroidIconButton(
                      onPressed: _noopPressed,
                      icon: CupertinoIcons.mail_solid,
                    ),
                  ),
                  GlassAndroidBadge(
                    child: GlassAndroidIconButton(
                      onPressed: _noopPressed,
                      icon: CupertinoIcons.chat_bubble_fill,
                    ),
                  ),
                  CupertinoActivityIndicator(radius: 14),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

void _noop() {}

class _OverlaysDemo extends StatefulWidget {
  const _OverlaysDemo();

  @override
  State<_OverlaysDemo> createState() => _OverlaysDemoState();
}

class _OverlaysDemoState extends State<_OverlaysDemo> {
  String _sort = 'Date';
  bool _showHidden = false;
  String _fruit = 'Apple';
  DateTime? _date;

  static const _fruits = ['Apple', 'Banana', 'Cherry', 'Mango', 'Orange'];

  List<GlassAndroidMenuEntry> get _menu => [
    GlassAndroidMenuItem(
      label: 'Select',
      icon: CupertinoIcons.checkmark_circle,
      onTap: () => showGlassAndroidToast(context, 'Select'),
    ),
    GlassAndroidMenuItem(
      label: 'New Folder',
      icon: CupertinoIcons.folder_badge_plus,
      onTap: () => showGlassAndroidToast(context, 'New folder'),
    ),
    const GlassAndroidMenuDivider(),
    GlassAndroidMenuItem(
      label: 'Sort By',
      subtitle: _sort,
      icon: CupertinoIcons.arrow_up_arrow_down,
      children: [
        for (final s in const ['Name', 'Date', 'Size', 'Kind'])
          GlassAndroidMenuItem(
            label: s,
            checked: s == _sort,
            onTap: () => setState(() => _sort = s),
          ),
      ],
    ),
    GlassAndroidMenuItem(
      label: 'Show Hidden Files',
      checked: _showHidden,
      onTap: () => setState(() => _showHidden = !_showHidden),
    ),
    const GlassAndroidMenuItem(label: 'Unavailable', enabled: false),
    const GlassAndroidMenuDivider(),
    GlassAndroidMenuItem(
      label: 'Delete',
      icon: CupertinoIcons.trash,
      destructive: true,
      onTap: () =>
          showGlassAndroidToast(context, 'Deleted', icon: CupertinoIcons.trash),
    ),
  ];

  Future<void> _loading() async {
    final close = showGlassAndroidLoading(context, label: 'Loading');
    await Future<void>.delayed(const Duration(seconds: 2));
    close();
  }

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    return GlassAndroidScaffold(
      backdrop: const _Wallpaper(),
      title: 'Overlays',
      trailing: [
        GlassAndroidPopupMenu(
          entries: _menu,
          builder: (context, open) => GlassAndroidIconButton(
            icon: CupertinoIcons.ellipsis,
            onPressed: open,
          ),
        ),
      ],
      children: [
        _Section(
          'Pop-up menu',
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              GlassAndroidPopupMenu(
                entries: _menu,
                builder: (context, open) => GlassAndroidButton(
                  label: 'Sort: $_sort',
                  icon: CupertinoIcons.chevron_up_chevron_down,
                  onPressed: open,
                ),
              ),
              GlassAndroidPopupMenu(
                entries: _menu,
                builder: (context, open) => GlassAndroidIconButton(
                  icon: CupertinoIcons.ellipsis,
                  onPressed: open,
                ),
              ),
            ],
          ),
        ),
        _Section(
          'Context menu (long-press)',
          Row(
            children: [
              for (final color in [
                palette.accent,
                palette.warning,
                palette.success,
              ])
                Expanded(
                  child: Padding(
                    padding: const .symmetric(horizontal: 5),
                    child: GlassAndroidContextMenu(
                      entries: [
                        GlassAndroidMenuItem(
                          label: 'Copy',
                          icon: CupertinoIcons.doc_on_doc,
                          onTap: () => showGlassAndroidToast(
                            context,
                            'Copied',
                            icon: CupertinoIcons.doc_on_doc,
                          ),
                        ),
                        const GlassAndroidMenuItem(
                          label: 'Share',
                          icon: CupertinoIcons.square_arrow_up,
                        ),
                        const GlassAndroidMenuItem(
                          label: 'Favorite',
                          icon: CupertinoIcons.heart,
                        ),
                        const GlassAndroidMenuDivider(),
                        const GlassAndroidMenuItem(
                          label: 'Delete',
                          icon: CupertinoIcons.trash,
                          destructive: true,
                        ),
                      ],
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: .circular(18),
                            gradient: LinearGradient(
                              begin: .topLeft,
                              end: .bottomRight,
                              colors: [color, color.withValues(alpha: 0.5)],
                            ),
                          ),
                          child: const Icon(
                            CupertinoIcons.photo_fill,
                            color: Color(0xFFFFFFFF),
                            size: 34,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        _Section(
          'Alerts and sheets',
          GlassAndroidListSection(
            glass: true,
            margin: .zero,
            children: [
              GlassAndroidListTile(
                title: 'Alert',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.exclamationmark_bubble_fill,
                  color: palette.warning,
                ),
                onTap: () => showGlassAndroidAlert(
                  context: context,
                  title: 'Allow notifications?',
                  message:
                      'Notifications may include alerts, sounds and badges.',
                  actions: [
                    const GlassAndroidAlertAction(label: 'Don’t Allow'),
                    GlassAndroidAlertAction(
                      label: 'Allow',
                      isDefault: true,
                      onPressed: () =>
                          showGlassAndroidToast(context, 'Allowed'),
                    ),
                  ],
                ),
              ),
              GlassAndroidListTile(
                title: 'Alert with three actions',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.trash_fill,
                  color: palette.destructive,
                ),
                onTap: () => showGlassAndroidAlert(
                  context: context,
                  title: 'Delete this photo?',
                  message: 'This photo will be deleted from all your devices.',
                  actions: const [
                    GlassAndroidAlertAction(label: 'Delete', destructive: true),
                    GlassAndroidAlertAction(label: 'Move to Album'),
                    GlassAndroidAlertAction(label: 'Cancel', isDefault: true),
                  ],
                ),
              ),
              GlassAndroidListTile(
                title: 'Alert with text field',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.pencil,
                  color: palette.accent,
                ),
                onTap: () => showGlassAndroidAlert(
                  context: context,
                  title: 'Rename',
                  content: const GlassAndroidTextField(
                    placeholder: 'New name',
                    glass: false,
                    height: 44,
                    autofocus: true,
                  ),
                  actions: const [
                    GlassAndroidAlertAction(label: 'Cancel'),
                    GlassAndroidAlertAction(label: 'Save', isDefault: true),
                  ],
                ),
              ),
              GlassAndroidListTile(
                title: 'Action sheet',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.square_list_fill,
                  color: palette.success,
                ),
                onTap: () => showGlassAndroidActionSheet(
                  context: context,
                  title: 'Photo',
                  message: 'Choose what to do with this photo.',
                  actions: [
                    GlassAndroidAlertAction(
                      label: 'Save to Files',
                      onPressed: () => showGlassAndroidToast(context, 'Saved'),
                    ),
                    const GlassAndroidAlertAction(label: 'Duplicate'),
                    const GlassAndroidAlertAction(
                      label: 'Delete Photo',
                      destructive: true,
                    ),
                  ],
                  cancel: const GlassAndroidAlertAction(label: 'Cancel'),
                ),
              ),
              GlassAndroidListTile(
                title: 'Bottom sheet',
                subtitle: 'Medium and large heights, drag to resize',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.rectangle_dock,
                  color: palette.accent,
                ),
                onTap: () => showGlassAndroidSheet<void>(
                  context: context,
                  builder: (context) => const _SheetContent(),
                ),
              ),
              GlassAndroidListTile(
                title: 'Picker',
                additionalInfo: _fruit,
                leading: GlassAndroidListIcon(
                  CupertinoIcons.list_number,
                  color: palette.warning,
                ),
                onTap: () async {
                  final i = await showGlassAndroidPicker(
                    context: context,
                    title: 'Fruit',
                    items: _fruits,
                    initialIndex: _fruits.indexOf(_fruit),
                  );
                  if (i != null && mounted) setState(() => _fruit = _fruits[i]);
                },
              ),
              GlassAndroidListTile(
                title: 'Date picker',
                additionalInfo: _date == null
                    ? 'None'
                    : '${_date!.day}/${_date!.month}/${_date!.year}',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.calendar,
                  color: palette.destructive,
                ),
                onTap: () async {
                  final d = await showGlassAndroidDatePicker(
                    context: context,
                    title: 'Date',
                    initial: _date,
                    mode: .date,
                  );
                  if (d != null && mounted) setState(() => _date = d);
                },
              ),
              GlassAndroidListTile(
                title: 'Toast',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.bell_fill,
                  color: palette.success,
                ),
                onTap: () => showGlassAndroidToast(
                  context,
                  'Added to favorites',
                  icon: CupertinoIcons.heart_fill,
                ),
              ),
              GlassAndroidListTile(
                title: 'Loading',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.hourglass,
                  color: palette.accent,
                ),
                onTap: () => unawaited(_loading()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SheetContent extends StatefulWidget {
  const _SheetContent();

  @override
  State<_SheetContent> createState() => _SheetContentState();
}

class _SheetContentState extends State<_SheetContent> {
  bool _wifi = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const .fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          children: [
            GlassAndroidIconButton(
              icon: CupertinoIcons.xmark,
              iconSize: 17,
              onPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: Text(
                'Sheet',
                textAlign: .center,
                style: _headline(context),
              ),
            ),
            const SizedBox(width: 44),
          ],
        ),
        const SizedBox(height: 18),
        GlassAndroidListSection(
          glass: true,
          children: [
            GlassAndroidListTile(
              title: 'Wi-Fi',
              trailing: GlassAndroidSwitch(
                value: _wifi,
                onChanged: (v) => setState(() => _wifi = v),
              ),
            ),
            const GlassAndroidListTile(
              title: 'Bluetooth',
              additionalInfo: 'On',
            ),
          ],
        ),
        Text(
          'Drag the sheet up to the large height, or down to close it.',
          style: _footnote(context),
        ),
        const SizedBox(height: 300),
      ],
    );
  }
}

class _ListsDemo extends StatefulWidget {
  const _ListsDemo();

  @override
  State<_ListsDemo> createState() => _ListsDemoState();
}

class _ListsDemoState extends State<_ListsDemo> {
  bool _airplane = false;
  String _appearance = 'Automatic';
  final List<String> _mail = ['Design review', 'Lunch on Friday', 'Invoice'];

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    return GlassAndroidScaffold(
      backdrop: const _Wallpaper(),
      title: 'Lists',
      background: palette.groupedBackground,
      children: [
        GlassAndroidListSection(
          glass: true,
          header: 'Connectivity',
          footer: 'Turn on Airplane Mode to stop all wireless connections.',
          children: [
            GlassAndroidListTile(
              title: 'Airplane Mode',
              leading: GlassAndroidListIcon(
                CupertinoIcons.airplane,
                color: palette.warning,
              ),
              trailing: GlassAndroidSwitch(
                value: _airplane,
                onChanged: (v) => setState(() => _airplane = v),
              ),
            ),
            GlassAndroidListTile(
              title: 'Wi-Fi',
              additionalInfo: 'Home',
              leading: GlassAndroidListIcon(
                CupertinoIcons.wifi,
                color: palette.accent,
              ),
              onTap: () {},
            ),
            GlassAndroidListTile(
              title: 'Bluetooth',
              additionalInfo: 'On',
              leading: GlassAndroidListIcon(
                CupertinoIcons.bluetooth,
                color: palette.accent,
              ),
              onTap: () {},
            ),
          ],
        ),
        GlassAndroidListSection(
          glass: true,
          header: 'Appearance',
          children: [
            for (final a in const ['Automatic', 'Light', 'Dark'])
              GlassAndroidListTile(
                title: a,
                showChevron: false,
                trailing: a == _appearance
                    ? Icon(
                        CupertinoIcons.checkmark_alt,
                        color: palette.accent,
                        size: 20,
                      )
                    : null,
                onTap: () => setState(() => _appearance = a),
              ),
          ],
        ),
        GlassAndroidListSection(
          glass: true,
          header: 'Disclosure',
          children: [
            GlassAndroidDisclosureTile(
              title: 'Advanced',
              leading: GlassAndroidListIcon(
                CupertinoIcons.gear_alt_fill,
                color: palette.secondaryLabel,
              ),
              children: const [
                GlassAndroidListTile(
                  title: 'Developer Mode',
                  additionalInfo: 'Off',
                ),
                GlassAndroidListTile(
                  title: 'Diagnostics',
                  additionalInfo: 'On',
                ),
              ],
            ),
          ],
        ),
        GlassAndroidListSection(
          glass: true,
          header: 'Swipe actions',
          footer: 'Swipe a row left or right.',
          children: [
            for (final m in _mail)
              GlassAndroidSwipeActions(
                key: ValueKey(m),
                leading: [
                  GlassAndroidSwipeAction(
                    icon: CupertinoIcons.envelope_open_fill,
                    label: 'Read',
                    color: palette.accent,
                    onPressed: () =>
                        showGlassAndroidToast(context, 'Marked as read'),
                  ),
                ],
                trailing: [
                  GlassAndroidSwipeAction(
                    icon: CupertinoIcons.flag_fill,
                    label: 'Flag',
                    color: palette.warning,
                    onPressed: () => showGlassAndroidToast(context, 'Flagged'),
                  ),
                  GlassAndroidSwipeAction(
                    icon: CupertinoIcons.trash_fill,
                    label: 'Delete',
                    onPressed: () => setState(() => _mail.remove(m)),
                  ),
                ],
                child: GlassAndroidListTile(
                  title: m,
                  subtitle: 'Swipe to see actions',
                  onTap: () {},
                ),
              ),
          ],
        ),
        _Section(
          'Glass section',
          GlassAndroidListSection(
            glass: true,
            margin: .zero,
            children: [
              GlassAndroidListTile(
                title: 'Now Playing',
                subtitle: 'Liquid Glass — Live',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.music_note_2,
                  color: palette.destructive,
                ),
                onTap: () {},
              ),
              GlassAndroidListTile(
                title: 'Up Next',
                additionalInfo: '12',
                leading: GlassAndroidListIcon(
                  CupertinoIcons.list_bullet,
                  color: palette.accent,
                ),
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BarsDemo extends StatefulWidget {
  const _BarsDemo();

  @override
  State<_BarsDemo> createState() => _BarsDemoState();
}

class _BarsDemoState extends State<_BarsDemo> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return GlassAndroidScaffold(
      backdrop: const _Wallpaper(),
      title: 'Bars',
      trailing: const [
        GlassAndroidButtonGroup(
          icons: [CupertinoIcons.square_arrow_up, CupertinoIcons.ellipsis],
        ),
      ],
      children: [
        _Section(
          'Navigation bar',
          GlassAndroidListSection(
            glass: true,
            margin: .zero,
            children: [
              GlassAndroidListTile(
                title: 'Open a pushed page',
                subtitle: 'Large title that collapses when you scroll',
                onTap: () => Navigator.push(
                  context,
                  CupertinoPageRoute<void>(builder: (_) => const _DetailDemo()),
                ),
              ),
            ],
          ),
        ),
        _Section(
          'Tab bar',
          GlassAndroidTabBar(
            selectedIndex: _tab,
            onChanged: (i) => setState(() => _tab = i),
            items: const [
              GlassAndroidTabItem(CupertinoIcons.house_fill, 'Home'),
              GlassAndroidTabItem(CupertinoIcons.heart_fill, 'Saved'),
              GlassAndroidTabItem(CupertinoIcons.person_fill, 'Profile'),
            ],
          ),
        ),
        _Section(
          'Toolbar',
          GlassAndroidToolbar(
            leading: [
              GlassAndroidToolbarGroup(
                items: [
                  GlassAndroidToolbarItem(
                    icon: CupertinoIcons.trash,
                    onPressed: () => showGlassAndroidToast(context, 'Delete'),
                  ),
                ],
              ),
            ],
            center: GlassAndroidButton(
              label: '3 selected',
              size: .small,
              onPressed: () {},
            ),
            trailing: [
              GlassAndroidToolbarGroup(
                items: [
                  GlassAndroidToolbarItem(
                    icon: CupertinoIcons.folder,
                    onPressed: () => showGlassAndroidToast(context, 'Move'),
                  ),
                  GlassAndroidToolbarItem(
                    icon: CupertinoIcons.square_arrow_up,
                    onPressed: () => showGlassAndroidToast(context, 'Share'),
                  ),
                  const GlassAndroidToolbarItem(icon: CupertinoIcons.ellipsis),
                ],
              ),
            ],
          ),
        ),
        const _Section(
          'Search bar',
          GlassAndroidSearchBar(placeholder: 'Search photos'),
        ),
      ],
    );
  }
}

class _DetailDemo extends StatelessWidget {
  const _DetailDemo();

  @override
  Widget build(BuildContext context) {
    return GlassAndroidScaffold(
      backdrop: const _Wallpaper(),
      title: 'Detail',
      trailing: [
        GlassAndroidPopupMenu(
          entries: [
            GlassAndroidMenuItem(
              label: 'Share',
              icon: CupertinoIcons.square_arrow_up,
              onTap: () => showGlassAndroidToast(context, 'Shared'),
            ),
            const GlassAndroidMenuItem(
              label: 'Rename',
              icon: CupertinoIcons.pencil,
            ),
          ],
          builder: (context, open) => GlassAndroidIconButton(
            icon: CupertinoIcons.ellipsis,
            onPressed: open,
          ),
        ),
      ],
      bottomBar: GlassAndroidToolbar(
        leading: [
          GlassAndroidToolbarGroup(
            items: [
              GlassAndroidToolbarItem(
                icon: CupertinoIcons.heart,
                onPressed: () {},
              ),
            ],
          ),
        ],
        trailing: [
          GlassAndroidToolbarGroup(
            items: [
              GlassAndroidToolbarItem(
                icon: CupertinoIcons.info,
                onPressed: () {},
              ),
              GlassAndroidToolbarItem(
                icon: CupertinoIcons.trash,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
      children: [
        for (var i = 0; i < 30; i++)
          Padding(
            padding: const .only(bottom: 10),
            child: GlassAndroidListSection(
              glass: true,
              margin: .zero,
              children: [
                GlassAndroidListTile(
                  title: 'Row ${i + 1}',
                  subtitle: 'Scroll to collapse the title',
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SearchDemo extends StatefulWidget {
  const _SearchDemo();

  @override
  State<_SearchDemo> createState() => _SearchDemoState();
}

class _SearchDemoState extends State<_SearchDemo> {
  static const _all = [
    'Alerts',
    'Badges',
    'Buttons',
    'Checkbox',
    'Context menu',
    'Date picker',
    'Navigation bar',
    'Page control',
    'Picker',
    'Pop-up menu',
    'Progress bar',
    'Radio',
    'Search bar',
    'Segmented control',
    'Sheet',
    'Slider',
    'Stepper',
    'Swipe actions',
    'Switch',
    'Tab bar',
    'Text field',
    'Toast',
    'Toolbar',
  ];
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = _all
        .where((e) => e.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return GlassAndroidScaffold(
      backdrop: const _Wallpaper(),
      title: 'Search',
      header: Padding(
        padding: const .only(bottom: 18),
        child: GlassAndroidSearchBar(
          autofocus: true,
          placeholder: 'Search components',
          onChanged: (q) => setState(() => _query = q),
        ),
      ),
      children: [
        if (results.isEmpty)
          Padding(
            padding: const .only(top: 40),
            child: Center(
              child: Text('No results', style: _subheadline(context)),
            ),
          )
        else
          GlassAndroidListSection(
            glass: true,
            children: [
              for (final r in results)
                GlassAndroidListTile(title: r, onTap: () {}),
            ],
          ),
      ],
    );
  }
}

class _Wallpaper extends StatelessWidget {
  const _Wallpaper();

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _WallpaperPainter(
          dark: GlassAndroidPalette.of(context) == .dark,
        ),
      ),
    );
  }
}

class _WallpaperPainter extends CustomPainter {
  const _WallpaperPainter({required this.dark});

  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: .topLeft,
          end: .bottomRight,
          colors: dark
              ? const [Color(0xFF0B1026), Color(0xFF1B0B2E), Color(0xFF04202A)]
              : const [Color(0xFFE9F1FF), Color(0xFFFDEAF4), Color(0xFFE5FBF3)],
        ).createShader(rect),
    );
    const blobs = [
      (0.15, 0.12, 0.45, Color(0xFF5E9BFF)),
      (0.85, 0.25, 0.40, Color(0xFFFF6FB1)),
      (0.30, 0.48, 0.50, Color(0xFFFFB35C)),
      (0.80, 0.62, 0.45, Color(0xFF3FD8C4)),
      (0.20, 0.85, 0.45, Color(0xFFA78BFA)),
      (0.75, 0.95, 0.40, Color(0xFF5E9BFF)),
    ];
    for (final (x, y, r, color) in blobs) {
      final c = Offset(size.width * x, size.height * y);
      final radius = size.width * r;
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: dark ? 0.55 : 0.5),
              color.withValues(alpha: 0),
            ],
          ).createShader(.fromCircle(center: c, radius: radius)),
      );
    }
    final wave = Paint()
      ..style = .stroke
      ..strokeWidth = 1.6
      ..color = dark ? const Color(0x40FFFFFF) : const Color(0x8CFFFFFF);
    for (var j = 0; j < 14; j++) {
      final path = Path();
      final y0 = size.height * (j + 0.5) / 14;
      for (double x = 0; x <= size.width; x += 6) {
        final y = y0 + math.sin(x / size.width * math.pi * 2 + j) * 14;
        x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      canvas.drawPath(path, wave);
    }
  }

  @override
  bool shouldRepaint(_WallpaperPainter old) => old.dark != dark;
}

TextStyle _headline(BuildContext context) => TextStyle(
  fontSize: 17,
  fontWeight: .w600,
  letterSpacing: -0.4,
  color: GlassAndroidPalette.of(context).label,
);

TextStyle _subheadline(BuildContext context) => TextStyle(
  fontSize: 15,
  letterSpacing: -0.2,
  color: GlassAndroidPalette.of(context).secondaryLabel,
);

TextStyle _footnote(BuildContext context) => TextStyle(
  fontSize: 13,
  letterSpacing: -0.1,
  color: GlassAndroidPalette.of(context).secondaryLabel,
);

void _noopPressed() {}
