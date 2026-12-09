import 'package:material_ui/material_ui.dart';

class AppColors {
  final bool dark;

  const AppColors(this.dark);

  static AppColors of(BuildContext context) =>
      AppColors(Theme.of(context).brightness == Brightness.dark);

  Color get text => dark ? Colors.white : const Color(0xFF0F1B3D);
  Color get sub => dark ? const Color(0xFF22D3EE) : const Color(0xFF4B5B82);
  Color get primary => dark ? const Color(0xFF22D3EE) : const Color(0xFF0E7490);
  Color get onPrimary => dark ? const Color(0xFF0A1433) : Colors.white;
  Color get accent => dark ? const Color(0xFFFACC15) : const Color(0xFFB45309);
  Color get card => dark ? const Color(0xCC12224F) : Colors.white;
  Color get border =>
      dark ? const Color(0xFF2B4C8F) : const Color.fromARGB(255, 84, 129, 228);
  Color get nav => dark ? const Color(0xFF0A1430) : Colors.white;
  Color get navActive =>
      dark ? const Color(0xFF15345A) : const Color(0xFFD7E8EE);
  Color get dialog => dark ? const Color(0xFF1322AF) : Colors.white;
  Color get heart => const Color(0xFFE8456B);
  Color get danger => dark ? const Color(0xFFF43F5E) : const Color(0xFFDC2626);
}
