import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../language/zh.dart';
import '../language/en.dart';

class TlLocalizationsRP {
  TlLocalizationsRP(this._locale);

  Locale _locale;

  Locale get locale => _locale;

  set locale(Locale value) {
    _locale = value;
  }

  // 用于获取文字信息
  static TlLocalizationsRP of(BuildContext context) {
    return Localizations.of(context, TlLocalizationsRP);
  }

  $(String key) {
    return _localizedValues[_locale.languageCode][key] ?? key ?? '';
  }

  String get main => $('main');

  String get news => $('news');

  String get mine => $('mine');

  String get themeSetting => $('themeSetting');

  String get languageSetting => $('languageSetting');

  String get chinese => $('chinese');

  String get english => $('english');

  String get product => $('product');

  String get cart => $('cart');

  String get custom_widget => $('custom_widget');

  String get appTitle => $('custom_widget');

  static Map _localizedValues = {...en, ...zh};
}

class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() {
    return const Locale('zh', 'CN');
  }

  void setLocale(Locale next) {
    if (next.languageCode == state.languageCode) return;
    state = next;
  }

  void switchLocale() {
    if (state.languageCode == 'zh') {
      state = const Locale('en');
    } else {
      state = const Locale('zh');
    }
  }
}

final localeNotifierProvider = NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);
