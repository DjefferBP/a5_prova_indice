import 'package:c1_djeffer/models/planet.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart';

class PlanetCard extends StatelessWidget {
  final Planet planet;
  final bool selected;
  final VoidCallback onTap;
  const PlanetCard({
    super.key,
    required this.planet,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return AnimatedScale(
      duration: const Duration(milliseconds: 300),
      scale: selected ? 1 : 0.88,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: selected ? 1 : 0.6,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: GestureDetector(
            onTap: onTap,
            child: AppCard(
              borderColor: selected ? c.accent : null,
              borderWidth: selected ? 2.5 : 1,
              child: Column(
                children: [
                  Expanded(child: Image.asset(planet.thumb)),
                  const SizedBox(height: 12),
                  Text(
                    planet.name,
                    style: TextStyle(
                      color: c.text,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    planet.type,
                    style: TextStyle(color: c.sub, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
