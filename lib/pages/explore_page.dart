import 'package:c1_djeffer/models/planet.dart';
import 'package:flutter/widgets.dart';

class ExplorePage extends StatefulWidget {
  final Planet planet;
  const new({super.key, required this.planet});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
