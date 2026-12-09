class Planet {
  final String id;
  final int order;
  final String name;
  final String type;
  final double distanceMkm;
  final int diameterKm;
  final int yearDays;
  final int orbitSeconds;
  final String description;
  final String image;

  const Planet({
    required this.id,
    required this.order,
    required this.name,
    required this.type,
    required this.diameterKm,
    required this.distanceMkm,
    required this.yearDays,
    required this.orbitSeconds,
    required this.description,
    required this.image,
  });

  factory Planet.fromJson(Map<String, dynamic> j) {
    return Planet(
      id: j['id'] as String,
      order: j['order'] as int,
      name: j['name'] as String,
      type: j['type'] as String,
      diameterKm: j['diameterKm'] as int,
      distanceMkm: j['distanceMkm'] as double,
      yearDays: j['yearDays'] as int,
      orbitSeconds: j['orbitSeconds'] as int,
      description: j['description'] as String,
      image: j['image'] as String,
    );
  }

  String get thumb => 'assets/planetas/miniaturas/${id}_256.png';
}

String formatInt(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - 1) % 3 == 0) b.write('.');
    b.write(s[i]);
  }

  return b.toString();
}

String formatDecimal(double v) {
  final parts = v.toStringAsFixed(1).split('.');
  return '${formatInt(int.parse(parts[0]))},${parts[1]}';
}
