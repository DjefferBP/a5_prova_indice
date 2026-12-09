import 'package:c1_djeffer/widgets/app_icon.dart';
import 'package:material_ui/material_ui.dart';

class ArrowButton extends StatelessWidget {
  final String icon;
  final VoidCallback? onTap;
  const ArrowButton({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: onTap == null ? 0.25 : 1,
    child: IconButton(onPressed: onTap, icon: AppIcon(icon, size: 32)),
  );
}
