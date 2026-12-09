import 'package:c1_djeffer/models/planet.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteCard extends StatelessWidget {
  final Planet planet;
  final VoidCallback onTap;
  const FavoriteCard({super.key, required this.planet, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Material(
      color: c.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: c.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Image.asset(planet.thumb, width: 60, height: 60),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                      style: TextStyle(color: c.sub, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Icon(Icons.drag_handle, color: c.text, size: 28),
            ],
          ),
        ),
      ),
    );
  }
}
