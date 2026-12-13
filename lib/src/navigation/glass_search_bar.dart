import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/buttons/glass_button.dart';
import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// A Liquid Glass search field with a clear button and a close button that
/// appears while focused.
class GlassAndroidSearchBar extends StatefulWidget {
  /// Creates a search bar.
  const GlassAndroidSearchBar({
    super.key,
    this.controller,
    this.placeholder = 'Search',
    this.onChanged,
    this.onSubmitted,
    this.onCancel,
    this.autofocus = false,
    this.height,
    this.style,
  });

  /// Controls the text.
  final TextEditingController? controller;

  /// Gray text shown while empty.
  final String placeholder;

  /// Called on every change.
  final ValueChanged<String>? onChanged;

  /// Called when the search key is pressed.
  final ValueChanged<String>? onSubmitted;

  /// Called when the close button is pressed.
  final VoidCallback? onCancel;

  /// Focuses the field when it appears.
  final bool autofocus;

  /// Height of the field. Defaults to 48.
  final double? height;

  /// Colors, text styles and sizes. Wins over
  /// [GlassAndroidThemeData.textField].
  final GlassAndroidTextFieldStyle? style;

  @override
  State<GlassAndroidSearchBar> createState() => _GlassSearchBarState();
}

class _GlassSearchBarState extends State<GlassAndroidSearchBar> {
  TextEditingController? _own;
  final FocusNode _focus = FocusNode();

  TextEditingController get _controller =>
      widget.controller ?? (_own ??= TextEditingController());

  @override
  void initState() {
    super.initState();
    _focus.addListener(_refresh);
    _controller.addListener(_refresh);
  }

  @override
  void didUpdateWidget(GlassAndroidSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    final old = oldWidget.controller ?? _own;
    if (old != _controller) {
      old?.removeListener(_refresh);
      _controller.addListener(_refresh);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_refresh);
    _focus.dispose();
    _own?.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  void _cancel() {
    _clear();
    _focus.unfocus();
    widget.onCancel?.call();
  }

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).textField ??
                const GlassAndroidTextFieldStyle())
            .merge(widget.style);
    final h = widget.height ?? s.height ?? 48;
    final focused = _focus.hasFocus;
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: h,
            child: LiquidGlass(
              borderRadius: s.borderRadius,
              settings: glassSurface(
                context,
                glass: s.glass,
                background: s.backgroundColor,
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  Icon(
                    GlassAndroidTheme.of(context).icons.search,
                    size: 19,
                    color: s.iconColor ?? palette.secondaryLabel,
                  ),
                  Expanded(
                    child: CupertinoTextField(
                      controller: _controller,
                      focusNode: _focus,
                      autofocus: widget.autofocus,
                      placeholder: widget.placeholder,
                      decoration: null,
                      padding: const .symmetric(horizontal: 8),
                      style: glassText(
                        context,
                        GlassAndroidTextStyles.body(context),
                        s.textStyle,
                      ),
                      placeholderStyle: glassText(
                        context,
                        GlassAndroidTextStyles.body(context)
                            .copyWith(color: palette.secondaryLabel),
                        s.placeholderStyle,
                      ),
                      cursorColor: s.cursorColor ?? palette.accent,
                      textInputAction: .search,
                      onChanged: widget.onChanged,
                      onSubmitted: widget.onSubmitted,
                    ),
                  ),
                  if (_controller.text.isNotEmpty)
                    GestureDetector(
                      onTap: _clear,
                      behavior: .opaque,
                      child: Padding(
                        padding: const .symmetric(horizontal: 12),
                        child: Icon(
                          GlassAndroidTheme.of(context).icons.clear,
                          size: 18,
                          color: s.clearButtonColor ?? palette.tertiaryLabel,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 14),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          child: focused
              ? Padding(
                  padding: const .only(left: 10),
                  child: GlassAndroidIconButton(
                    icon: GlassAndroidTheme.of(context).icons.close,
                    semanticLabel: 'Close search',
                    size: h,
                    iconSize: 17,
                    onPressed: _cancel,
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
