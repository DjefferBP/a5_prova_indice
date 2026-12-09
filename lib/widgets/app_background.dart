import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppBackground extends StatelessWidget {
  final Widget child;
  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: c.dark
          ? const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/fundos/fundo_espacial_1080x1920.jpg'),
                fit: BoxFit.cover,
              ),
            )
          : const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFE6EEFC), Color(0xFFF6F9FF)],
              ),
            ),
      child: child,
    );
  }
}
