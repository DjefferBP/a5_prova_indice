import 'package:c1_djeffer/app_state.dart';
import 'package:c1_djeffer/models/planet.dart';
import 'package:c1_djeffer/pages/details_page.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/utils/fade_route.dart';
import 'package:c1_djeffer/widgets/app_card.dart';
import 'package:c1_djeffer/widgets/pill_button.dart';
import 'package:c1_djeffer/widgets/planet_card.dart';
import 'package:c1_djeffer/widgets/planet_filter_chip.dart';
import 'package:material_ui/material_ui.dart';

const _filters = ['Todos', 'Rochosos', 'Gasosos', 'Gelo'];
const _filterType = {
  'Rochosos': 'Rochoso',
  'Gasosos': 'Gasoso',
  'Gelo': 'Gelo',
};

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = PageController(viewportFraction: 0.5);
  String _filter = 'Todos';
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Planet> _filtered(AppState s) => _filter == 'Todos'
      ? s.planets
      : s.planets.where((p) => p.type == _filterType[_filter]).toList();

  void _setFilter(String f) {
    if (f == _filter) return;
    setState(() {
      _filter = f;
      _page = 0;
    });
    if (_controller.hasClients) _controller.jumpToPage(0);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final c = AppColors.of(context);
    final list = _filtered(state);
    final earth = state.byId('terra');

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 16, 8),
          child: Row(
            children: [
              Image.asset('assets/logo/simbolo.png', width: 36),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Astro',
                        style: TextStyle(color: c.text),
                      ),
                      TextSpan(
                        text: 'Explorer',
                        style: TextStyle(color: c.primary),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Material(
                color: c.card,
                shape: CircleBorder(side: BorderSide(color: c.border)),
                child: IconButton(
                  tooltip: 'Alternar tema',
                  onPressed: () =>
                      state.toogleTheme(Theme.of(context).brightness),
                  icon: Icon(Icons.dark_mode_outlined, color: c.accent),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: AppCard(
            padding: const EdgeInsets.fromLTRB(20, 18, 12, 18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DESTAQUE',
                        style: TextStyle(
                          color: c.accent,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        earth.name,
                        style: TextStyle(
                          color: c.text,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        earth.description,
                        style: TextStyle(color: c.sub, fontSize: 15),
                      ),
                      const SizedBox(height: 14),
                      PillButton(
                        label: 'Explorar Sistema Solar',
                        icon: 'sistema_solar',
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        onTap: () => state.setTab(1),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Image.asset(earth.image, width: 110, height: 110),
              ],
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: Row(
            children: [
              for (final f in _filters)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: PlanetFilterChip(
                    label: f,
                    active: f == _filter,
                    onTap: () => _setFilter(f),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              final h = (box.maxHeight - 16).clamp(120.0, 230.0);
              return Center(
                child: SizedBox(
                  height: h,
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: list.length,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemBuilder: (_, i) => PlanetCard(
                      planet: list[i],
                      selected: i == _page,
                      onTap: () => Navigator.of(context).push(
                        fadeRoute(
                          DetailsPage(initialIndex: state.indexOf(list[i].id)),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < list.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _page ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _page ? c.accent : c.sub.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
