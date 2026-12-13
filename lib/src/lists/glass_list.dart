import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

GlassAndroidListStyle _listStyle(
  BuildContext context,
  GlassAndroidListStyle? style,
) => (GlassAndroidTheme.of(context).list ?? const GlassAndroidListStyle())
    .merge(style);

/// A rounded card of rows with an optional header and footer, like iOS
/// grouped lists.
///
/// Its [style] also applies to the [GlassAndroidListTile]s inside it.
class GlassAndroidListSection extends StatelessWidget {
  /// Creates a section.
  const GlassAndroidListSection({
    super.key,
    required this.children,
    this.header,
    this.footer,
    this.glass = false,
    this.margin = const .only(bottom: 26),
    this.style,
  });

  /// Default corner radius of the card.
  static const radius = 26.0;

  /// The rows, usually [GlassAndroidListTile]s.
  final List<Widget> children;

  /// Text above the card, shown in capitals.
  final String? header;

  /// Text under the card.
  final String? footer;

  /// Liquid Glass card instead of a solid one.
  final bool glass;

  /// Space around the section.
  final EdgeInsets margin;

  /// Colors, text styles and radius of the section and its rows. Wins over
  /// [GlassAndroidThemeData.list].
  final GlassAndroidListStyle? style;

  double _insetOf(Widget child) => switch (child) {
    GlassAndroidListTile(leading: final Widget _) => 58,
    GlassAndroidDisclosureTile(leading: final Widget _) => 58,
    _ => 16,
  };

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s = _listStyle(context, style);
    final r = s.borderRadius ?? radius;
    final theme = GlassAndroidTheme.of(context);
    final column = GlassAndroidTheme(
      data: theme.copyWith(list: s),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Padding(
                padding: .only(left: _insetOf(children[i - 1])),
                child: Container(
                  height: 0.5,
                  color: s.separatorColor ?? palette.separator,
                ),
              ),
            children[i],
          ],
        ],
      ),
    );
    final card = ClipRRect(borderRadius: .circular(r), child: column);
    return Padding(
      padding: margin,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          if (header != null)
            Padding(
              padding: const .fromLTRB(18, 0, 18, 7),
              child: Text(
                header!.toUpperCase(),
                style: glassText(
                  context,
                  GlassAndroidTextStyles.footnote(context),
                  s.headerStyle,
                ),
              ),
            ),
          if (glass)
            LiquidGlass(
              borderRadius: r,
              settings: glassSurface(
                context,
                glass: s.glass,
                background: s.backgroundColor,
              ),
              child: card,
            )
          else
            DecoratedBox(
              decoration: BoxDecoration(
                color: s.backgroundColor ?? palette.surface,
                borderRadius: .circular(r),
              ),
              child: card,
            ),
          if (footer != null)
            Padding(
              padding: const .fromLTRB(18, 7, 18, 0),
              child: Text(
                footer!,
                style: glassText(
                  context,
                  GlassAndroidTextStyles.footnote(context),
                  s.footerStyle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A white icon on a colored rounded square, for the leading slot of a
/// [GlassAndroidListTile].
class GlassAndroidListIcon extends StatelessWidget {
  /// Creates a list icon.
  const GlassAndroidListIcon(
    this.icon, {
    super.key,
    required this.color,
    this.iconColor = const Color(0xFFFFFFFF),
  });

  /// The icon.
  final IconData icon;

  /// Background of the square.
  final Color color;

  /// Color of the icon.
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: ShapeDecoration(
        shape: RoundedSuperellipseBorder(borderRadius: .circular(8)),
        color: color,
      ),
      child: Icon(icon, size: 18, color: iconColor),
    );
  }
}

/// A row of a [GlassAndroidListSection] with a title, optional subtitle,
/// leading widget, trailing widget or info text, and a chevron when tappable.
class GlassAndroidListTile extends StatefulWidget {
  /// Creates a list row.
  const GlassAndroidListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.additionalInfo,
    this.onTap,
    this.showChevron,
    this.destructive = false,
    this.style,
  });

  /// Main text.
  final String title;

  /// Smaller text under the title.
  final String? subtitle;

  /// Widget before the text, often a [GlassAndroidListIcon].
  final Widget? leading;

  /// Widget at the end, for example a [GlassAndroidSwitch].
  final Widget? trailing;

  /// Gray text at the end, for example the current value.
  final String? additionalInfo;

  /// Called on tap.
  final VoidCallback? onTap;

  /// Shows the chevron. Defaults to `true` when tappable without [trailing].
  final bool? showChevron;

  /// Draws the title in the destructive color.
  final bool destructive;

  /// Colors and text styles. Wins over the section's and the theme's
  /// [GlassAndroidListStyle].
  final GlassAndroidListStyle? style;

  @override
  State<GlassAndroidListTile> createState() => _GlassListTileState();
}

class _GlassListTileState extends State<GlassAndroidListTile> {
  bool _pressed = false;

  void _press(bool value) {
    if (widget.onTap != null) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s = _listStyle(context, widget.style);
    final chevron =
        widget.showChevron ?? (widget.onTap != null && widget.trailing == null);
    final title = glassText(
      context,
      GlassAndroidTextStyles.body(context),
      s.titleStyle,
    );
    return Semantics(
      button: widget.onTap != null,
      child: GestureDetector(
        behavior: .opaque,
        onTapDown: (_) => _press(true),
        onTapCancel: () => _press(false),
        onTapUp: (_) {
          _press(false);
          widget.onTap?.call();
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: _pressed ? 40 : 260),
          color: _pressed
              ? s.pressedColor ?? palette.fill
              : const Color(0x00000000),
          constraints: const BoxConstraints(minHeight: 52),
          padding: const .symmetric(horizontal: 16, vertical: 9),
          child: Row(
            children: [
              if (widget.leading != null) ...[
                widget.leading!,
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisSize: .min,
                  children: [
                    Text(
                      widget.title,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: widget.destructive
                          ? title.copyWith(
                              color: s.destructiveColor ?? palette.destructive,
                            )
                          : title,
                    ),
                    if (widget.subtitle != null)
                      Text(
                        widget.subtitle!,
                        maxLines: 2,
                        overflow: .ellipsis,
                        style: glassText(
                          context,
                          GlassAndroidTextStyles.subheadline(context),
                          s.subtitleStyle,
                        ),
                      ),
                  ],
                ),
              ),
              if (widget.additionalInfo != null)
                Padding(
                  padding: const .only(left: 8),
                  child: Text(
                    widget.additionalInfo!,
                    maxLines: 1,
                    style: glassText(
                      context,
                      GlassAndroidTextStyles.body(context)
                          .copyWith(color: palette.secondaryLabel),
                      s.additionalInfoStyle,
                    ),
                  ),
                ),
              if (widget.trailing != null)
                Padding(padding: const .only(left: 8), child: widget.trailing),
              if (chevron)
                Padding(
                  padding: const .only(left: 8),
                  child: Icon(
                    GlassAndroidTheme.of(context).icons.disclosure,
                    size: 16,
                    color: s.chevronColor ?? palette.tertiaryLabel,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A row that expands to show more rows under it.
class GlassAndroidDisclosureTile extends StatefulWidget {
  /// Creates a disclosure row.
  const GlassAndroidDisclosureTile({
    super.key,
    required this.title,
    required this.children,
    this.leading,
    this.initiallyExpanded = false,
    this.style,
  });

  /// Main text.
  final String title;

  /// Widget before the text.
  final Widget? leading;

  /// Rows shown when expanded.
  final List<Widget> children;

  /// Starts expanded.
  final bool initiallyExpanded;

  /// Colors and text styles. Wins over the section's and the theme's
  /// [GlassAndroidListStyle].
  final GlassAndroidListStyle? style;

  @override
  State<GlassAndroidDisclosureTile> createState() =>
      _GlassDisclosureTileState();
}

class _GlassDisclosureTileState extends State<GlassAndroidDisclosureTile> {
  late bool _expanded = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final palette = GlassAndroidPalette.of(context);
    final s = _listStyle(context, widget.style);
    return Column(
      children: [
        GlassAndroidListTile(
          title: widget.title,
          leading: widget.leading,
          showChevron: false,
          style: widget.style,
          trailing: AnimatedRotation(
            turns: _expanded ? 0.25 : 0,
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            child: Icon(
              GlassAndroidTheme.of(context).icons.disclosure,
              size: 16,
              color: s.chevronColor ?? palette.accent,
            ),
          ),
          onTap: () {
            glassHaptic();
            setState(() => _expanded = !_expanded);
          },
        ),
        ClipRect(
          child: AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            alignment: .topCenter,
            child: _expanded
                ? Column(
                    children: [
                      for (final child in widget.children) ...[
                        Padding(
                          padding: .only(
                            left: widget.leading != null ? 58 : 16,
                          ),
                          child: Container(
                            height: 0.5,
                            color: s.separatorColor ?? palette.separator,
                          ),
                        ),
                        Padding(
                          padding: .only(left: widget.leading != null ? 42 : 0),
                          child: child,
                        ),
                      ],
                    ],
                  )
                : const SizedBox(width: .infinity),
          ),
        ),
      ],
    );
  }
}

/// One action revealed by swiping a [GlassAndroidSwipeActions] row.
class GlassAndroidSwipeAction {
  /// Creates a swipe action.
  const GlassAndroidSwipeAction({
    required this.icon,
    required this.onPressed,
    this.label,
    this.color,
    this.iconColor,
  });

  /// The icon.
  final IconData icon;

  /// Called on tap. The row closes first.
  final VoidCallback onPressed;

  /// Text under the icon, when there is room.
  final String? label;

  /// Background of the action. Defaults to the destructive color.
  final Color? color;

  /// Color of the icon. Defaults to white.
  final Color? iconColor;
}

/// Wraps a row so swiping it reveals actions, like iOS mail.
class GlassAndroidSwipeActions extends StatefulWidget {
  /// Creates a swipeable row.
  const GlassAndroidSwipeActions({
    super.key,
    required this.child,
    this.trailing = const [],
    this.leading = const [],
  });

  /// The row.
  final Widget child;

  /// Actions revealed by swiping left.
  final List<GlassAndroidSwipeAction> trailing;

  /// Actions revealed by swiping right.
  final List<GlassAndroidSwipeAction> leading;

  @override
  State<GlassAndroidSwipeActions> createState() => _GlassSwipeActionsState();
}

class _GlassSwipeActionsState extends State<GlassAndroidSwipeActions>
    with SingleTickerProviderStateMixin {
  static const _actionWidth = 66.0;
  late final AnimationController _dx = .unbounded(vsync: this);

  double get _trailW => widget.trailing.length * _actionWidth + 8;
  double get _leadW => widget.leading.length * _actionWidth + 8;

  @override
  void dispose() {
    _dx.dispose();
    super.dispose();
  }

  void _update(DragUpdateDetails d) {
    final min = widget.trailing.isEmpty ? 0.0 : -_trailW * 1.25;
    final max = widget.leading.isEmpty ? 0.0 : _leadW * 1.25;
    _dx.value = (_dx.value + d.delta.dx).clamp(min, max);
  }

  void _end(DragEndDetails d) {
    final v = d.velocity.pixelsPerSecond.dx;
    var target = 0.0;
    if (_dx.value < 0 && (_dx.value < -_trailW / 2 || v < -500) && v < 500) {
      target = -_trailW;
    } else if (_dx.value > 0 &&
        (_dx.value > _leadW / 2 || v > 500) &&
        v > -500) {
      target = _leadW;
    }
    if (target != 0 && _dx.value.abs() < target.abs()) glassHaptic();
    _dx.spring(target, desc: glassSmooth, velocity: v);
  }

  void _close() => _dx.spring(0, desc: glassSmooth);

  Widget _actions(List<GlassAndroidSwipeAction> actions, double reveal) {
    final palette = GlassAndroidPalette.of(context);
    return Row(
      mainAxisSize: .min,
      children: [
        for (final a in actions)
          SizedBox(
            width: _actionWidth,
            child: LayoutBuilder(
              builder: (context, c) {
                final size = (c.maxHeight - 12).clamp(34.0, 50.0);
                final showLabel = a.label != null && c.maxHeight >= size + 30;
                return Center(
                  child: Transform.scale(
                    scale: reveal.clamp(0.0, 1.0),
                    child: GestureDetector(
                      onTap: () {
                        _close();
                        a.onPressed();
                      },
                      child: Column(
                        mainAxisSize: .min,
                        children: [
                          Container(
                            width: size,
                            height: size,
                            decoration: ShapeDecoration(
                              shape: const StadiumBorder(),
                              color: a.color ?? palette.destructive,
                            ),
                            child: Icon(
                              a.icon,
                              size: size * 0.42,
                              color: a.iconColor ?? const Color(0xFFFFFFFF),
                            ),
                          ),
                          if (showLabel)
                            Padding(
                              padding: const .only(top: 3),
                              child: Text(
                                a.label!,
                                maxLines: 1,
                                style: GlassAndroidTextStyles.footnote(context)
                                    .copyWith(fontSize: 11),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: _update,
      onHorizontalDragEnd: _end,
      child: AnimatedBuilder(
        animation: _dx,
        builder: (context, child) {
          final dx = _dx.value;
          return Stack(
            children: [
              if (dx < 0)
                Positioned(
                  right: 4,
                  top: 0,
                  bottom: 0,
                  child: _actions(widget.trailing, -dx / _trailW),
                ),
              if (dx > 0)
                Positioned(
                  left: 4,
                  top: 0,
                  bottom: 0,
                  child: _actions(widget.leading, dx / _leadW),
                ),
              Transform.translate(
                offset: Offset(dx, 0),
                child: GestureDetector(
                  onTap: dx.abs() > 1 ? _close : null,
                  child: AbsorbPointer(absorbing: dx.abs() > 1, child: child),
                ),
              ),
            ],
          );
        },
        child: widget.child,
      ),
    );
  }
}
