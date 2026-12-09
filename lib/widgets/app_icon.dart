import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppIcon extends StatelessWidget {
  final String name;
  final double size;
  final Color? color;
  const AppIcon(this.name, {super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/icones/$name.png',
    width: size,
    height: size,
    color: color ?? AppColors.of(context).text,
  );
}
