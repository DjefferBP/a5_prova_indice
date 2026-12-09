import 'package:c1_djeffer/theme/app_colors.dart';
import 'package:c1_djeffer/widgets/app_icon.dart';
import 'package:material_ui/material_ui.dart';

class PillButton extends StatelessWidget {
  final String label;
  final String? icon;
  final VoidCallback? onTap;
  final bool filled;
  final Color? color;
  final EdgeInsets padding;

  const PillButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.filled = true,
    this.color,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final base = color ?? c.primary;
    final enabled = onTap != null;
    final fg = filled ? (color != null ? Colors.white : c.onPrimary) : c.text;
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: filled ? base : Colors.transparent,
        shape: StadiumBorder(
          side: filled
              ? BorderSide.none
              : BorderSide(color: c.border, width: 1.5),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  AppIcon(icon!, size: 20, color: fg),
                  const SizedBox(width: 10),
                ],
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: fg,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
