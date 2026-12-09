import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

ThemeData buildThemeData(Brightness b) {
  final c = AppColors(b == Brightness.dark);

  return ThemeData(
    brightness: b,
    scaffoldBackgroundColor: c.dark
        ? const Color(0xFF0A1433)
        : const Color(0xFFEAF1FD),

    colorScheme: ColorScheme.fromSeed(
      seedColor: c.primary,
      brightness: b,
      primary: c.primary,
    ),
  );
}
