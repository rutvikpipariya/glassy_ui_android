import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

import 'package:glassy_ui_android/src/buttons/glass_button.dart';
import 'package:glassy_ui_android/src/core/glass_core.dart';
import 'package:glassy_ui_android/src/liquid_glass/components.dart';
import 'package:glassy_ui_android/src/liquid_glass/liquid_glass.dart';
import 'package:glassy_ui_android/src/theme/glass_android_styles.dart';
import 'package:glassy_ui_android/src/theme/glass_android_theme.dart';

/// A transparent top bar with a centered title and glass buttons on each
/// side. [GlassAndroidScaffold] adds it for you.
class GlassAndroidNavigationBar extends StatelessWidget {
  /// Creates a navigation bar.
  const GlassAndroidNavigationBar({
    super.key,
    this.title,
    this.leading,
    this.trailing = const [],
    this.titleOpacity = 1,
    this.background,
    this.glassTitle = false,
    this.style,
  });

  /// Height of the bar below the status bar.
  static const height = 56.0;

  /// Centered title.
  final String? title;

  /// Widget on the left, usually a [GlassAndroidBackButton].
  final Widget? leading;

  /// Widgets on the right.
  final List<Widget> trailing;

  /// Opacity of the title, used to fade it in on scroll.
  final double titleOpacity;

  /// Color the bar fades from. Defaults to the page background.
  final Color? background;

  /// Puts the title in a glass capsule, for pages with an image behind.
  final bool glassTitle;

  /// Colors and text styles. Wins over [GlassAndroidThemeData.navigationBar].
  final GlassAndroidNavigationBarStyle? style;

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context);
    final opacity = titleOpacity.clamp(0.0, 1.0);
    final s =
        (GlassAndroidTheme.of(context).navigationBar ??
                const GlassAndroidNavigationBarStyle())
            .merge(style);
    final bg =
        background ??
        s.backgroundColor ??
        GlassAndroidPalette.of(context).background;
    final titleStyle = glassText(
      context,
      GlassAndroidTextStyles.headline(context),
      s.titleStyle,
    );
    return SizedBox(
      height: pad.top + height + 8,
      child: Stack(
        children: [
          if (glassTitle)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: pad.top + 22,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomCenter,
                      colors: [
                        bg.withValues(alpha: 0.85),
                        bg.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (!glassTitle)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomCenter,
                      colors: [
                        bg,
                        bg.withValues(alpha: 0.94),
                        bg.withValues(alpha: 0),
                      ],
                      stops: const [0, 0.72, 1],
                    ),
                  ),
                ),
              ),
            ),
          if (title != null)
            Positioned(
              left: 110,
              right: 110,
              top: pad.top,
              height: height,
              child: Center(
                child: glassTitle
                    ? SizedBox(
                        height: 40,
                        child: LiquidGlass(
                          opacity: opacity,
                          settings: glassSurface(context, glass: s.glass),
                          child: Opacity(
                            opacity: opacity,
                            child: Padding(
                              padding: const .symmetric(horizontal: 18),
                              child: Center(
                                widthFactor: 1,
                                child: Text(
                                  title!,
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: titleStyle,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                    : Opacity(
                        opacity: opacity,
                        child: Text(
                          title!,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: titleStyle,
                        ),
                      ),
              ),
            ),
          if (leading != null)
            Positioned(left: 16, top: pad.top + 6, child: leading!),
          if (trailing.isNotEmpty)
            Positioned(
              right: 16,
              top: pad.top + 6,
              child: Row(
                children: [
                  for (var i = 0; i < trailing.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    trailing[i],
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A scrolling page with a large title that shrinks into a
/// [GlassAndroidNavigationBar], and an optional floating bottom bar.
class GlassAndroidScaffold extends StatefulWidget {
  /// Creates a page.
  const GlassAndroidScaffold({
    super.key,
    this.title,
    this.largeTitle = true,
    this.leading,
    this.trailing = const [],
    this.header,
    this.children = const [],
    this.bottomBar,
    this.controller,
    this.background,
    this.backdrop,
    this.padding = const .symmetric(horizontal: 16),
    this.style,
  });

  /// Page title.
  final String? title;

  /// Shows [title] large above the content, fading into the bar on scroll.
  final bool largeTitle;

  /// Widget on the left of the bar. Defaults to a back button when the page
  /// can pop.
  final Widget? leading;

  /// Widgets on the right of the bar.
  final List<Widget> trailing;

  /// Widget between the large title and [children].
  final Widget? header;

  /// The page content.
  final List<Widget> children;

  /// Floating widget at the bottom, for example a [GlassAndroidToolbar].
  final Widget? bottomBar;

  /// Controls the scroll position.
  final ScrollController? controller;

  /// Page background. Defaults to the palette's background.
  final Color? background;

  /// Widget behind everything, for example an image.
  final Widget? backdrop;

  /// Padding around [children].
  final EdgeInsets padding;

  /// Colors and text styles. Wins over [GlassAndroidThemeData.navigationBar].
  final GlassAndroidNavigationBarStyle? style;

  @override
  State<GlassAndroidScaffold> createState() => _GlassScaffoldState();
}

class _GlassScaffoldState extends State<GlassAndroidScaffold> {
  ScrollController? _own;

  ScrollController get _scroll =>
      widget.controller ?? (_own ??= ScrollController());

  @override
  void dispose() {
    _own?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context);
    final palette = GlassAndroidPalette.of(context);
    final s =
        (GlassAndroidTheme.of(context).navigationBar ??
                const GlassAndroidNavigationBarStyle())
            .merge(widget.style);
    final bg = widget.background ?? s.backgroundColor ?? palette.background;
    final leading =
        widget.leading ??
        (Navigator.of(context).canPop()
            ? const GlassAndroidBackButton()
            : null);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: palette.brightness == .dark ? .light : .dark,
      child: ColoredBox(
        color: bg,
        child: Stack(
          children: [
            if (widget.backdrop != null)
              Positioned.fill(child: widget.backdrop!),
            ListView(
              controller: _scroll,
              addRepaintBoundaries: false,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: widget.padding.copyWith(
                top: pad.top + GlassAndroidNavigationBar.height + 8,
                bottom: pad.bottom + (widget.bottomBar != null ? 100 : 24),
              ),
              children: [
                if (widget.largeTitle && widget.title != null)
                  Padding(
                    padding: const .only(left: 4, bottom: 12),
                    child: Text(
                      widget.title!,
                      style: glassText(
                        context,
                        GlassAndroidTextStyles.largeTitle(context),
                        s.largeTitleStyle,
                      ),
                    ),
                  ),
                ?widget.header,
                ...widget.children,
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: AnimatedBuilder(
                animation: _scroll,
                builder: (context, _) {
                  final offset = _scroll.hasClients ? _scroll.offset : 0.0;
                  return GlassAndroidNavigationBar(
                    title: widget.title,
                    leading: leading,
                    trailing: widget.trailing,
                    background: bg,
                    style: widget.style,
                    glassTitle: widget.backdrop != null,
                    titleOpacity: widget.largeTitle
                        ? ((offset - 28) / 18).clamp(0.0, 1.0)
                        : 1,
                  );
                },
              ),
            ),
            if (widget.bottomBar != null)
              Positioned(
                left: 20,
                right: 20,
                bottom: math.max(pad.bottom - 10, 12),
                child: widget.bottomBar!,
              ),
          ],
        ),
      ),
    );
  }
}

/// Pages switched by a floating [GlassAndroidTabBar]. Each page is built the
/// first time it is shown and then kept alive.
class GlassAndroidTabScaffold extends StatefulWidget {
  /// Creates a tab scaffold.
  const GlassAndroidTabScaffold({
    super.key,
    required this.items,
    required this.builder,
    this.initialIndex = 0,
    this.trailingAction,
    this.onChanged,
    this.tabBarStyle,
  });

  /// The tabs.
  final List<GlassAndroidTabItem> items;

  /// Builds the page of a tab.
  final IndexedWidgetBuilder builder;

  /// Tab shown first.
  final int initialIndex;

  /// Widget next to the tab bar, for example a search button.
  final Widget? trailingAction;

  /// Called when the tab changes.
  final ValueChanged<int>? onChanged;

  /// Style of the tab bar. Wins over [GlassAndroidThemeData.tabBar].
  final GlassAndroidTabBarStyle? tabBarStyle;

  @override
  State<GlassAndroidTabScaffold> createState() => _GlassTabScaffoldState();
}

class _GlassTabScaffoldState extends State<GlassAndroidTabScaffold> {
  late int _index = widget.initialIndex;
  late final Set<int> _built = {_index};

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final pad = media.padding;
    return Stack(
      children: [
        MediaQuery(
          data: media.copyWith(padding: pad.copyWith(bottom: pad.bottom + 76)),
          child: IndexedStack(
            index: _index,
            children: [
              for (var i = 0; i < widget.items.length; i++)
                _built.contains(i)
                    ? widget.builder(context, i)
                    : const SizedBox.shrink(),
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
                  selectedIndex: _index,
                  items: widget.items,
                  style: widget.tabBarStyle,
                  onChanged: (i) {
                    glassHaptic();
                    setState(() {
                      _index = i;
                      _built.add(i);
                    });
                    widget.onChanged?.call(i);
                  },
                ),
              ),
              if (widget.trailingAction != null) ...[
                const SizedBox(width: 10),
                widget.trailingAction!,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
