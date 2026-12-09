import 'package:c1_djeffer/models/planet.dart';
import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/widgets/back_icon_button.dart';
import 'package:c1_djeffer/widgets/page_header.dart';
import 'package:c1_djeffer/widgets/pill_button.dart';
import 'package:material_ui/material_ui.dart';

class ExplorePage extends StatefulWidget {
  final Planet planet;
  const ExplorePage({super.key, required this.planet});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  double _scale = 1;
  double _startScale = 1;

  String get _label => '${_scale.toStringAsFixed(1).replaceAll('.', ',')}×';

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Scaffold(
      backgroundColor: c.nav,
      body: SafeArea(
        child: Column(
          children: [
            PageHeader(
              title: widget.planet.name,
              leading: const BackIconButton(),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: c.primary, width: 1.5),
                ),
                child: Text(
                  _label,
                  style: TextStyle(
                    color: c.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ClipRect(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onScaleStart: (_) => _startScale = _scale,
                  onScaleUpdate: (d) => setState(
                    () => _scale = (_startScale * d.scale).clamp(1.0, 3.0),
                  ),
                  child: Container(
                    color: c.dark ? Colors.black : const Color(0xFFDCE6F7),
                    alignment: Alignment.center,
                    child: Transform.scale(
                      scale: _scale,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Image.asset(widget.planet.image),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                children: [
                  Text(
                    'Pinça para ampliar: 1× a 3×',
                    style: TextStyle(color: c.sub, fontSize: 15),
                  ),
                  const SizedBox(height: 14),
                  PillButton(
                    label: 'Restaurar',
                    icon: 'restaurar',
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 14,
                    ),
                    onTap: () => setState(() => _scale = 1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
