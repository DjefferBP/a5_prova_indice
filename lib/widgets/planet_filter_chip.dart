import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class PlanetFilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const PlanetFilterChip({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? c.primary : c.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? c.primary : c.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? c.onPrimary : c.text,
            fontSize: 15,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
