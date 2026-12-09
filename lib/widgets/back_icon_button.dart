import 'package:c1_djeffer/widgets/app_icon.dart';
import 'package:material_ui/material_ui.dart';

class BackIconButton extends StatelessWidget {
  const BackIconButton({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => Navigator.of(context).pop(),
    icon: const AppIcon('voltar', size: 26),
    tooltip: 'Voltar',
  );
}
