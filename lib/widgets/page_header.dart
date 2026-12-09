import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class PageHeader extends StatelessWidget {
  final String title;
  final Widget? leading;
  final Widget? trailing;
  const PageHeader({
    super.key,
    required this.title,
    this.leading,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Column(
        children: [
          SizedBox(
            height: 48,
            child: Row(
              children: [
                SizedBox(
                  width: 72,
                  child: Align(alignment: Alignment.centerLeft, child: leading),
                ),
                Expanded(
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        title,
                        key: ValueKey(title),
                        style: TextStyle(
                          color: c.text,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 72,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: trailing,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Divider(height: 1, color: c.border),
          ),
        ],
      ),
    );
  }
}
