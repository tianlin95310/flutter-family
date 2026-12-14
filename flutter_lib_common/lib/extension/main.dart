import 'package:flutter/widgets.dart';

import '../i18n/riverpod/tl-localizations.dart';

extension TlX on BuildContext {
  String t(String key) => TlLocalizationsRP.of(this).$(key);
}
