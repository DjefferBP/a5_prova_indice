import 'package:c1_djeffer/app_state.dart';
import 'package:c1_djeffer/models/planet.dart';
import 'package:c1_djeffer/pages/details_page.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/utils/fade_route.dart';
import 'package:c1_djeffer/widgets/app_icon.dart';
import 'package:c1_djeffer/widgets/favorite_card.dart';
import 'package:c1_djeffer/widgets/page_header.dart';
import 'package:c1_djeffer/widgets/pill_button.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  Future<bool> _confirmRemove(BuildContext context, Planet p) async {
    final c = AppColors.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: c.dialog,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: c.border),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.warning_amber_rounded, color: c.danger, size: 32),
              const SizedBox(height: 8),
              Text(
                'Remover ${p.name} dos favoritos?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c.text,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'O planeta sairá da sua lista.',
                style: TextStyle(color: c.sub, fontSize: 14),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: PillButton(
                      label: 'Cancelar',
                      filled: false,
                      onTap: () => Navigator.of(ctx).pop(false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PillButton(
                      label: 'Remover',
                      color: c.danger,
                      onTap: () => Navigator.of(ctx).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    return ok ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final c = AppColors.of(context);
    final favs = state.favorites.map(state.byId).toList();

    return Column(
      children: [
        const PageHeader(title: 'Favoritos'),
        if (favs.isEmpty)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppIcon(
                    'favorito',
                    size: 96,
                    color: c.sub.withValues(alpha: 0.6),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Nenhum planeta favorito',
                    style: TextStyle(
                      color: c.text,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Adicione planetas na página de detalhes.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: c.sub, fontSize: 15),
                  ),
                  const SizedBox(height: 28),
                  PillButton(
                    label: 'Explorar planetas',
                    icon: 'sistema_solar',
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                    onTap: () => state.setTab(1),
                  ),
                ],
              ),
            ),
          )
        else ...[
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 8),
            child: Text(
              'Deslize para remover · segure e arraste para reordenar',
              style: TextStyle(color: c.sub, fontSize: 13),
            ),
          ),
          Expanded(
            child: ReorderableListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: favs.length,
              onReorderItem: state.reorderFavorite,
              buildDefaultDragHandles: false,
              proxyDecorator: (child, _, _) => Material(
                color: Colors.transparent,
                elevation: 8,
                borderRadius: BorderRadius.circular(16),
                child: child,
              ),
              itemBuilder: (context, i) {
                final p = favs[i];
                return ReorderableDelayedDragStartListener(
                  key: ValueKey(p.id),
                  index: i,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Dismissible(
                      key: ValueKey('dismiss_${p.id}'),
                      direction: DismissDirection.endToStart,
                      confirmDismiss: (_) => _confirmRemove(context, p),
                      onDismissed: (_) => state.removeFavorite(p.id),
                      background: Container(
                        decoration: BoxDecoration(
                          color: c.danger,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 24),
                        child: const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppIcon('lixeira', size: 24, color: Colors.white),
                            SizedBox(height: 4),
                            Text(
                              'Remover',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      child: FavoriteCard(
                        planet: p,
                        onTap: () => Navigator.of(context).push(
                          fadeRoute(
                            DetailsPage(initialIndex: state.indexOf(p.id)),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
