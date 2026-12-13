import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:glassy_ui_android/src/buttons/glass_button.dart';
import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/overlays/glass_bottom_sheet.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

GlassAndroidPickerStyle _pickerStyle(
  BuildContext context,
  GlassAndroidPickerStyle? style,
) => (GlassAndroidTheme.of(context).picker ?? const GlassAndroidPickerStyle())
    .merge(style);

/// Shows a wheel of [items] in a glass sheet. Returns the chosen index, or
/// `null` when closed.
Future<int?> showGlassAndroidPicker({
  required BuildContext context,
  required List<String> items,
  int initialIndex = 0,
  String? title,
  GlassAndroidPickerStyle? style,
  GlassAndroidSheetStyle? sheetStyle,
}) {
  final s = _pickerStyle(context, style);
  return showGlassAndroidSheet<int>(
    context: context,
    detents: const [.height(340)],
    style: sheetStyle,
    builder: (context) => _PickerBody(
      items: items,
      initialIndex: initialIndex,
      title: title,
      style: s,
    ),
  );
}

/// Shows a date and/or time wheel in a glass sheet. Returns the chosen date,
/// or `null` when closed.
Future<DateTime?> showGlassAndroidDatePicker({
  required BuildContext context,
  DateTime? initial,
  DateTime? minimum,
  DateTime? maximum,
  CupertinoDatePickerMode mode = .dateAndTime,
  String? title,
  GlassAndroidPickerStyle? style,
  GlassAndroidSheetStyle? sheetStyle,
}) {
  var selected = initial ?? DateTime.now();
  final s = _pickerStyle(context, style);
  return showGlassAndroidSheet<DateTime>(
    context: context,
    detents: const [.height(360)],
    style: sheetStyle,
    builder: (context) => _PickerFrame(
      title: title,
      style: s,
      onDone: () => Navigator.pop(context, selected),
      child: CupertinoDatePicker(
        initialDateTime: selected,
        minimumDate: minimum,
        maximumDate: maximum,
        mode: mode,
        onDateTimeChanged: (d) => selected = d,
      ),
    ),
  );
}

class _PickerFrame extends StatelessWidget {
  const _PickerFrame({
    required this.child,
    required this.onDone,
    required this.style,
    this.title,
  });

  final GlassAndroidPickerStyle style;
  final Widget child;
  final VoidCallback onDone;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    return SafeArea(
      top: false,
      child: Column(
        children: [
          Padding(
            padding: const .fromLTRB(14, 0, 14, 4),
            child: Row(
              children: [
                GlassAndroidIconButton(
                  icon: GlassAndroidTheme.of(context).icons.close,
                  semanticLabel: 'Close',
                  iconSize: 17,
                  color: style.cancelColor,
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    title ?? '',
                    textAlign: .center,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: glassText(
                      context,
                      GlassAndroidTextStyles.headline(context),
                      style.titleStyle,
                    ),
                  ),
                ),
                GlassAndroidIconButton(
                  icon: GlassAndroidTheme.of(context).icons.checkmark,
                  semanticLabel: 'Done',
                  iconSize: 20,
                  color: style.confirmColor ?? palette.accent,
                  onPressed: onDone,
                ),
              ],
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _PickerBody extends StatefulWidget {
  const _PickerBody({
    required this.items,
    required this.initialIndex,
    required this.style,
    this.title,
  });

  final GlassAndroidPickerStyle style;
  final List<String> items;
  final int initialIndex;
  final String? title;

  @override
  State<_PickerBody> createState() => _PickerBodyState();
}

class _PickerBodyState extends State<_PickerBody> {
  late final FixedExtentScrollController _controller =
      FixedExtentScrollController(initialItem: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _PickerFrame(
      title: widget.title,
      style: widget.style,
      onDone: () => Navigator.pop(context, _index),
      child: CupertinoPicker(
        scrollController: _controller,
        itemExtent: 38,
        onSelectedItemChanged: (i) {
          _index = i;
          glassHaptic();
        },
        children: [
          for (final item in widget.items)
            Center(
              child: Text(
                item,
                style: glassText(
                  context,
                  GlassAndroidTextStyles.body(context).copyWith(fontSize: 21),
                  widget.style.itemTextStyle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
