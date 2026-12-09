import 'package:c1_djeffer/app_state.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/widgets/app_background.dart';
import 'package:c1_djeffer/widgets/app_icon.dart';
import 'package:c1_djeffer/widgets/back_icon_button.dart';
import 'package:c1_djeffer/widgets/details_body.dart';
import 'package:c1_djeffer/widgets/page_header.dart';
import 'package:material_ui/material_ui.dart';

class DetailsPage extends StatefulWidget {
  final int initialIndex;
  const DetailsPage({super.key, required this.initialIndex});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late int _index = widget.initialIndex;

  void _go(int delta, int count) {
    final next = _index + delta;
    if (next < 0 || next >= count) return;
    setState(() => _index = next);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final c = AppColors.of(context);
    final count = state.planets.length;
    final p = state.planets[_index];
    final fav = state.isFavorite(p.id);
    final hasPrev = _index > 0, hasNext = _index < count - 1;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              PageHeader(
                title: p.name,
                leading: const BackIconButton(),
                trailing: IconButton(
                  tooltip: 'Favorito',
                  onPressed: () => state.toggleFavorite(p.id),
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, a) =>
                        ScaleTransition(scale: a, child: child),
                    child: AppIcon(
                      fav ? 'favorito_preenchido' : 'favorito',
                      key: ValueKey(fav),
                      size: 28,
                      color: fav ? c.heart : c.text,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragEnd: (d) {
                    final v = d.primaryVelocity ?? 0;
                    if (v < -200) _go(1, count);
                    if (v > 200) _go(-1, count);
                  },
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: DetailsBody(
                      key: ValueKey(p.id),
                      planet: p,
                      onPrev: hasPrev ? () => _go(-1, count) : null,
                      onNext: hasNext ? () => _go(1, count) : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
