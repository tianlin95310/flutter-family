import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
class TLThemesRPM3 {
  static const Color defaultColor = Colors.blueAccent;

  Color _seedColor = defaultColor;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  set themeMode(ThemeMode value) {
    _themeMode = value;
  }

  Color get seedColor => _seedColor;

  set seedColor(Color value) {
    _seedColor = value;
  }

  ThemeData get theme => getTheme(Brightness.light);

  ThemeData get darkTheme => getTheme(Brightness.dark);

  Brightness estimateBrightnessForColorHCT(Color color) {
    final hct = Hct.fromInt(color.toARGB32());
    // Tone 范围 0-100，0 是黑，100 是白
    // Material 3 的规范：tone >= 60 视为浅色
    return hct.tone >= 60 ? Brightness.light : Brightness.dark;
  }

  ThemeData getTheme(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      // brightness: ThemeData.estimateBrightnessForColor(_seedColor)
      // brightness: estimateBrightnessForColorHCT(_seedColor)
        brightness: brightness,
    );
    return ThemeData(
      // useMaterial3: false,
      colorScheme: colorScheme,
      // brightness: colorScheme.brightness,
      scaffoldBackgroundColor: colorScheme.surface,
      iconTheme: IconThemeData(color: colorScheme.onSurface),
      primaryIconTheme: IconThemeData(color: colorScheme.onPrimary),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: colorScheme.onSurface),
      ),
      textTheme: TextTheme(
        bodySmall: TextStyle(color: colorScheme.onSurfaceVariant),
        bodyMedium: TextStyle(color: colorScheme.onSurface),
        bodyLarge: TextStyle(color: colorScheme.onSurface),
      ),
      hintColor: colorScheme.onSurfaceVariant
    );
  }

  TLThemesRPM3();

  TLThemesRPM3.formValue(this._seedColor, this._themeMode);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TLThemesRPM3 && runtimeType == other.runtimeType && _seedColor == other._seedColor && _themeMode == other._themeMode;

  @override
  int get hashCode => Object.hash(_seedColor, _themeMode);

  TLThemesRPM3 copyWith({seedColor, themeMode}) {
    return TLThemesRPM3.formValue(
      seedColor ?? _seedColor,
      themeMode ?? _themeMode,
    );
  }

  @override
  String toString() {
    return 'TLThemesRPM3{_seedColor: $_seedColor, _themeMode: $_themeMode}';
  }

}

class TLThemesNotifier extends Notifier<TLThemesRPM3> {
  @override
  TLThemesRPM3 build() {
    return TLThemesRPM3();
  }

  set seedColor(Color value) => state = state.copyWith(seedColor: value);

  set themeMode(ThemeMode value) => state = state.copyWith(themeMode: value);
}

final themeNotifierProvider = NotifierProvider<TLThemesNotifier, TLThemesRPM3>(TLThemesNotifier.new);
