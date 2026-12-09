import 'package:c1_djeffer/app_state.dart';
import 'package:c1_djeffer/pages/favorites_page.dart';
import 'package:c1_djeffer/pages/home_page.dart';
import 'package:c1_djeffer/pages/solar_page.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/widgets/app_background.dart';
import 'package:c1_djeffer/widgets/nav_item.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ShellPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
    value: 1,
  );

  AppState? _state;
  int _showTab = 0;

  @override
  void didChangeDependencies() {
    final s = AppScope.of(context);
    if (_state != s) {
      _state?.removeListener(_onState);
      _state = s..addListener(_onState);
      _showTab = s.tab;
    }
    super.didChangeDependencies();
  }

  void _onState() {
    if (_state!.tab != _showTab) {
      _showTab = _state!.tab;
      _fade.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _state?.removeListener(_onState);
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final c = AppColors.of(context);
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: FadeTransition(
            opacity: _fade,
            child: IndexedStack(
              index: state.tab,
              children: const [HomePage(), SolarPage(), FavoritesPage()],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: c.nav,
          border: Border(top: BorderSide(color: c.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 74,
            child: Row(
              children: [
                NavItem(index: 0, icon: 'inicio', label: 'Início'),
                NavItem(
                  index: 1,
                  icon: 'sistema_solar',
                  label: 'Sistema Solar',
                ),
                NavItem(index: 2, icon: 'favorito', label: 'Favoritos'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
