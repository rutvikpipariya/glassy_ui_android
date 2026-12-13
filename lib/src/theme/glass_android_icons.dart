import 'package:cupertino_ui/cupertino_ui.dart';

/// The icons glassy_ui_android widgets draw themselves.
///
/// Set it on [GlassAndroidThemeData.icons] to use your own icon set
/// everywhere, for example Material icons:
///
/// ```dart
/// GlassAndroidThemeData(
///   icons: GlassAndroidIcons(
///     back: Icons.arrow_back,
///     disclosure: Icons.chevron_right,
///   ),
/// )
/// ```
///
/// Icons you pass to a widget yourself, such as a tab or button icon, are
/// not affected.
@immutable
class GlassAndroidIcons {
  /// Creates an icon set. Every icon you leave out keeps its default.
  const GlassAndroidIcons({
    this.back = CupertinoIcons.chevron_back,
    this.disclosure = CupertinoIcons.chevron_forward,
    this.checkmark = CupertinoIcons.checkmark_alt,
    this.increment = CupertinoIcons.plus,
    this.decrement = CupertinoIcons.minus,
    this.search = CupertinoIcons.search,
    this.clear = CupertinoIcons.xmark_circle_fill,
    this.close = CupertinoIcons.xmark,
  });

  /// Back buttons and the back row of submenus.
  final IconData back;

  /// The chevron of list tiles that open something, and of submenu rows.
  final IconData disclosure;

  /// Checkbox tick, selected menu row and the picker's done button.
  final IconData checkmark;

  /// The stepper's plus button.
  final IconData increment;

  /// The stepper's minus button.
  final IconData decrement;

  /// The search field's leading icon.
  final IconData search;

  /// The search field's clear button.
  final IconData clear;

  /// Close and cancel buttons: the search bar's close and the picker's
  /// cancel.
  final IconData close;

  /// Returns a copy with the given icons replaced.
  GlassAndroidIcons copyWith({
    IconData? back,
    IconData? disclosure,
    IconData? checkmark,
    IconData? increment,
    IconData? decrement,
    IconData? search,
    IconData? clear,
    IconData? close,
  }) {
    return GlassAndroidIcons(
      back: back ?? this.back,
      disclosure: disclosure ?? this.disclosure,
      checkmark: checkmark ?? this.checkmark,
      increment: increment ?? this.increment,
      decrement: decrement ?? this.decrement,
      search: search ?? this.search,
      clear: clear ?? this.clear,
      close: close ?? this.close,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassAndroidIcons &&
      other.back == back &&
      other.disclosure == disclosure &&
      other.checkmark == checkmark &&
      other.increment == increment &&
      other.decrement == decrement &&
      other.search == search &&
      other.clear == clear &&
      other.close == close;

  @override
  int get hashCode => Object.hash(
    back,
    disclosure,
    checkmark,
    increment,
    decrement,
    search,
    clear,
    close,
  );
}
