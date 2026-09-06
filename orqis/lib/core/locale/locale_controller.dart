import 'package:flutter/material.dart';

/// A thin ValueNotifier that drives the app-wide locale.
/// Exposed via [LocaleScope] so any descendant widget can read or change locale.
class LocaleController extends ValueNotifier<Locale> {
  LocaleController() : super(const Locale('en'));

  bool get isHindi => value.languageCode == 'hi';

  void setEnglish() => value = const Locale('en');
  void setHindi() => value = const Locale('hi');

  void toggle() {
    if (isHindi) {
      setEnglish();
    } else {
      setHindi();
    }
  }
}

/// InheritedWidget that provides [LocaleController] to the widget tree.
class LocaleScope extends InheritedNotifier<LocaleController> {
  const LocaleScope({
    super.key,
    required LocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  static LocaleController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'No LocaleScope found in widget tree');
    return scope!.notifier!;
  }

  /// Safe version — returns null if no scope is found.
  static LocaleController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<LocaleScope>()
        ?.notifier;
  }
}
