import 'package:c1_djeffer/app_state.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/widgets/app_icon.dart';
import 'package:material_ui/material_ui.dart';

class NavItem extends StatelessWidget {
  final int index;
  final String icon;
  final String label;
  const NavItem({
    super.key,
    required this.index,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final c = AppColors.of(context);
    final active = state.tab == index;
    final color = active ? c.primary : c.sub;
    return Expanded(
      child: InkWell(
        onTap: () => state.setTab(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 64,
              height: 30,
              decoration: BoxDecoration(
                color: active ? c.navActive : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: AppIcon(icon, size: 22, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
