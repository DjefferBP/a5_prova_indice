import 'package:c1_djeffer/models/planet.dart';
import 'package:c1_djeffer/pages/explore_page.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/utils/fade_route.dart';
import 'package:c1_djeffer/widgets/app_card.dart';
import 'package:c1_djeffer/widgets/arrow_button.dart';
import 'package:c1_djeffer/widgets/pill_button.dart';
import 'package:c1_djeffer/widgets/stat_row.dart';
import 'package:material_ui/material_ui.dart';

class DetailsBody extends StatelessWidget {
  final Planet planet;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  const DetailsBody({
    super.key,
    required this.planet,
    this.onPrev,
    this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: c.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: c.border),
            ),
            child: Text(
              planet.type,
              style: TextStyle(
                color: c.accent,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                ArrowButton(icon: 'anterior', onTap: onPrev),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(planet.image),
                  ),
                ),
                ArrowButton(icon: 'proximo', onTap: onNext),
              ],
            ),
          ),
          AppCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(width: double.infinity),
                StatRow(
                  icon: Icons.public,
                  label: 'Distância média ao Sol',
                  value: '${formatDecimal(planet.distanceMkm)} milhões km',
                ),
                const SizedBox(height: 10),
                StatRow(
                  icon: Icons.straighten,
                  label: 'Diâmetro',
                  value: '${formatInt(planet.diameterKm)} km',
                ),
                const SizedBox(height: 10),
                StatRow(
                  icon: Icons.schedule,
                  label: 'Duração do ano',
                  value: '${formatInt(planet.yearDays)} dias terrestres',
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: AppCard(
              child: Text(
                planet.description,
                style: TextStyle(color: c.text, fontSize: 16),
              ),
            ),
          ),
          const SizedBox(height: 16),
          PillButton(
            label: 'Explorar imagem',
            icon: 'zoom_mais',
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
            onTap: () =>
                Navigator.of(context)
                    .push(fadeRoute(ExplorePage(planet: planet))),
          ),
        ],
      ),
    );
  }
}
