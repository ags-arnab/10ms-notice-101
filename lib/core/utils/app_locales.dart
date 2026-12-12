import 'dart:ui';

abstract final class AppLocales {
  static const Locale english = Locale('en');
  static const Locale bangla = Locale('bn');
  static const List<Locale> supported = [english, bangla];
}
