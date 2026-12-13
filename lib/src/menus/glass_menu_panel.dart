import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// An entry of a menu: [GlassAndroidMenuItem], [GlassAndroidMenuDivider] or
/// [GlassAndroidMenuHeader].
sealed class GlassAndroidMenuEntry {
  /// Creates an entry.
  const GlassAndroidMenuEntry();

  /// Height of the entry in the menu.
  double get height;
}

/// A tappable menu row. Give it [children] to open a submenu.
class GlassAndroidMenuItem extends GlassAndroidMenuEntry {
  /// Creates a menu item.
  const GlassAndroidMenuItem({
    required this.label,
    this.subtitle,
    this.icon,
    this.onTap,
    this.destructive = false,
    this.checked = false,
    this.enabled = true,
    this.children,
  });

  /// The text.
  final String label;

  /// Smaller text under the label.
  final String? subtitle;

  /// Icon before the label.
  final IconData? icon;

  /// Called when chosen. The menu closes first.
  final VoidCallback? onTap;

  /// Draws the item in the destructive color.
  final bool destructive;

  /// Shows a check mark.
  final bool checked;

  /// Whether the item can be chosen.
  final bool enabled;

  /// Entries of the submenu.
  final List<GlassAndroidMenuEntry>? children;

  /// Whether this item opens a submenu.
  bool get hasSubmenu => children != null && children!.isNotEmpty;

  @override
  double get height => subtitle == null ? 46 : 58;
}

/// A line between groups of menu items.
class GlassAndroidMenuDivider extends GlassAndroidMenuEntry {
  /// Creates a divider.
  const GlassAndroidMenuDivider();

  @override
  double get height => 13;
}

/// A small title above a group of menu items.
class GlassAndroidMenuHeader extends GlassAndroidMenuEntry {
  /// Creates a header.
  const GlassAndroidMenuHeader(this.title);

  /// The text.
  final String title;

  @override
  double get height => 32;
}

class _GlassMenuBack extends GlassAndroidMenuEntry {
  const _GlassMenuBack(this.item);

  final GlassAndroidMenuItem item;

  @override
  double get height => 46;
}

/// The glass panel of a menu. [GlassAndroidPopupMenu] and
/// [GlassAndroidContextMenu] show it for you; use it directly to embed a menu
/// in a page.
class GlassAndroidMenuPanel extends StatefulWidget {
  /// Creates a menu panel.
  const GlassAndroidMenuPanel({
    super.key,
    required this.entries,
    required this.onSelected,
    this.width = 250,
    this.maxHeight = .infinity,
    this.opacity = 1,
    this.style,
  });

  /// Default corner radius.
  static const radius = 26.0;

  /// Space above the first and below the last entry.
  static const padding = 8.0;

  /// The entries.
  final List<GlassAndroidMenuEntry> entries;

  /// Called with the chosen item.
  final ValueChanged<GlassAndroidMenuItem> onSelected;

  /// Width of the panel.
  final double width;

  /// Height above which the panel scrolls.
  final double maxHeight;

  /// Opacity, used by the open animation.
  final double opacity;

  /// Colors, text styles and radius. Wins over [GlassAndroidThemeData.menu].
  final GlassAndroidMenuStyle? style;

  /// Total height of [entries].
  static double heightOf(List<GlassAndroidMenuEntry> entries) =>
      entries.fold<double>(padding * 2, (sum, e) => sum + e.height);

  @override
  State<GlassAndroidMenuPanel> createState() => _GlassMenuPanelState();
}

class _GlassMenuPanelState extends State<GlassAndroidMenuPanel> {
  final List<GlassAndroidMenuItem> _path = [];
  int? _hover;
  Offset? _downAt;
  bool _scrolled = false;

  List<GlassAndroidMenuEntry> get _entries => _path.isEmpty
      ? widget.entries
      : [_GlassMenuBack(_path.last), ..._path.last.children!];

  bool get _scrollable =>
      GlassAndroidMenuPanel.heightOf(_entries) > widget.maxHeight + 0.5;

  int? _indexAt(Offset local) {
    if (local.dx < 0 || local.dx > widget.width) return null;
    var y = GlassAndroidMenuPanel.padding;
    final entries = _entries;
    for (var i = 0; i < entries.length; i++) {
      final e = entries[i];
      if (local.dy >= y && local.dy < y + e.height) {
        return switch (e) {
          GlassAndroidMenuItem(enabled: true) || _GlassMenuBack() => i,
          _ => null,
        };
      }
      y += e.height;
    }
    return null;
  }

  void _setHover(int? index) {
    if (index == _hover) return;
    if (index != null && _hover != null) glassHaptic();
    setState(() => _hover = index);
  }

  void _activate(int index) {
    final entry = _entries[index];
    switch (entry) {
      case _GlassMenuBack():
        glassHaptic();
        setState(() {
          _path.removeLast();
          _hover = null;
        });
      case GlassAndroidMenuItem(hasSubmenu: true):
        glassHaptic();
        setState(() {
          _path.add(entry);
          _hover = null;
        });
      case GlassAndroidMenuItem():
        glassHaptic();
        widget.onSelected(entry);
      case GlassAndroidMenuDivider() || GlassAndroidMenuHeader():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final entries = _entries;
    final style =
        (GlassAndroidTheme.of(context).menu ?? const GlassAndroidMenuStyle())
            .merge(widget.style);
    final radius = style.borderRadius ?? GlassAndroidMenuPanel.radius;
    final hasLeading = entries.any(
      (e) =>
          e is _GlassMenuBack ||
          (e is GlassAndroidMenuItem && (e.icon != null || e.checked)),
    );
    final column = Listener(
      behavior: .opaque,
      onPointerDown: (e) {
        _downAt = e.localPosition;
        _scrolled = false;
        _setHover(_indexAt(e.localPosition));
      },
      onPointerMove: (e) {
        if (_scrollable) {
          if (!_scrolled &&
              (e.localPosition - (_downAt ?? e.localPosition)).distance > 8) {
            _scrolled = true;
            _setHover(null);
          }
          return;
        }
        _setHover(_indexAt(e.localPosition));
      },
      onPointerUp: (e) {
        final index = _scrolled ? null : _indexAt(e.localPosition);
        _setHover(null);
        if (index != null) _activate(index);
      },
      onPointerCancel: (_) => _setHover(null),
      child: Padding(
        padding: const .symmetric(vertical: GlassAndroidMenuPanel.padding),
        child: Column(
          mainAxisSize: .min,
          children: [
            for (var i = 0; i < entries.length; i++)
              _MenuRow(
                entry: entries[i],
                highlighted: _hover == i,
                hasLeading: hasLeading,
                style: style,
              ),
          ],
        ),
      ),
    );
    return SizedBox(
      width: widget.width,
      child: LiquidGlass(
        borderRadius: radius,
        settings: glassSurface(
          context,
          glass: style.glass,
          background: style.backgroundColor,
          panel: true,
        ),
        opacity: widget.opacity,
        child: ClipRRect(
          borderRadius: .circular(radius),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: .topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: math.max(widget.maxHeight, 60),
              ),
              child: SingleChildScrollView(
                physics: _scrollable
                    ? const BouncingScrollPhysics()
                    : const NeverScrollableScrollPhysics(),
                child: Opacity(opacity: widget.opacity, child: column),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.entry,
    required this.highlighted,
    required this.hasLeading,
    required this.style,
  });

  final GlassAndroidMenuEntry entry;
  final bool highlighted;
  final bool hasLeading;
  final GlassAndroidMenuStyle style;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    return SizedBox(
      height: entry.height,
      child: switch (entry) {
        GlassAndroidMenuDivider() => Center(
          child: Container(
            height: 1,
            margin: const .symmetric(horizontal: 18),
            color: style.separatorColor ?? palette.separator,
          ),
        ),
        GlassAndroidMenuHeader(:final title) => Padding(
          padding: const .fromLTRB(18, 8, 18, 0),
          child: Text(
            title,
            maxLines: 1,
            overflow: .ellipsis,
            style: glassText(
              context,
              GlassAndroidTextStyles.footnote(context),
              style.headerStyle,
            ),
          ),
        ),
        _GlassMenuBack(:final item) => _rowBody(
          context,
          palette: palette,
          leading: Icon(
            GlassAndroidTheme.of(context).icons.back,
            size: 17,
            color: style.foregroundColor ?? palette.label,
          ),
          label: item.label,
          color: style.foregroundColor ?? palette.label,
          bold: true,
        ),
        final GlassAndroidMenuItem item => _item(context, palette, item),
      },
    );
  }

  Widget _item(
    BuildContext context,
    GlassAndroidPalette palette,
    GlassAndroidMenuItem item,
  ) {
    final color = !item.enabled
        ? palette.tertiaryLabel
        : item.destructive
        ? style.destructiveColor ?? palette.destructive
        : style.foregroundColor ?? palette.label;
    return _rowBody(
      context,
      palette: palette,
      leading: item.checked
          ? Icon(
              GlassAndroidTheme.of(context).icons.checkmark,
              size: 19,
              color: color,
            )
          : item.icon != null
          ? Icon(item.icon, size: 19, color: color)
          : null,
      label: item.label,
      subtitle: item.subtitle,
      color: color,
      trailing: item.hasSubmenu
          ? Icon(
              GlassAndroidTheme.of(context).icons.disclosure,
              size: 14,
              color: palette.secondaryLabel,
            )
          : null,
    );
  }

  Widget _rowBody(
    BuildContext context, {
    required GlassAndroidPalette palette,
    required String label,
    required Color color,
    Widget? leading,
    Widget? trailing,
    String? subtitle,
    bool bold = false,
  }) {
    return AnimatedContainer(
      duration: Duration(milliseconds: highlighted ? 60 : 180),
      margin: const .symmetric(horizontal: 6),
      padding: const .symmetric(horizontal: 12),
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: highlighted
            ? style.highlightColor ?? palette.selectedFill
            : const Color(0x00000000),
      ),
      child: Row(
        children: [
          if (hasLeading)
            SizedBox(
              width: 30,
              child: Align(alignment: .centerLeft, child: leading),
            ),
          Expanded(
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: glassText(
                    context,
                    GlassAndroidTextStyles.body(context)
                        .copyWith(fontWeight: bold ? .w600 : .w400),
                    style.textStyle,
                  ).copyWith(color: color),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: glassText(
                      context,
                      GlassAndroidTextStyles.footnote(context),
                      style.subtitleStyle,
                    ),
                  ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
