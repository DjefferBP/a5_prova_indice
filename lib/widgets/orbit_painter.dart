import 'package:material_ui/material_ui.dart';

class OrbitPainter extends CustomPainter {
  final List<double> rxs;
  final double ratio;
  final int selected;
  final Color color;
  final Color highlight;

  OrbitPainter({
    required this.rxs,
    required this.ratio,
    required this.selected,
    required this.color,
    required this.highlight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    for (var i = 0; i < rxs.length; i++) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = i == selected ? 2.5 : 1
        ..color = i == selected ? highlight : color;
      canvas.drawOval(
        Rect.fromCenter(
          center: center,
          width: rxs[i] * 2,
          height: rxs[i] * 2 * ratio,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(OrbitPainter old) =>
      old.selected != selected ||
      old.rxs.last != rxs.last ||
      old.color != color ||
      old.highlight != highlight ||
      old.ratio != ratio;
}
