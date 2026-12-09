import 'dart:convert';

import 'package:c1_djeffer/models/planet.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AppState extends ChangeNotifier {
  List<Planet> planets = [];
  final List<String> favorites = [];
  ThemeMode themeMode = ThemeMode.system;
  int tab = 0;
  String solarSelected = 'terra';

  Future<void> load() async {
    final raw = await rootBundle.loadString('data/planets.json');
    final data = jsonDecode(raw) as Map<String, dynamic>;

    planets =
        (data['planets'] as List)
            .map((e) => Planet.fromJson(e as Map<String, dynamic>))
            .toList()
          ..sort((a, b) => a.order.compareTo(b.order));
  }

  Planet byId(String id) => planets.firstWhere((p) => p.id == id);
  int indexOf(String id) => planets.indexWhere((p) => p.id == id);

  void toogleTheme(Brightness current) {
    themeMode = current == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setTab(int i) {
    if (tab == i) return;
    tab = i;
    notifyListeners();
  }

  void selectSolar(String id) {
    solarSelected = id;
    notifyListeners();
  }

  bool isFavorite(String id) => favorites.contains(id);

  void toggleFavorite(String id) {
    if (!favorites.remove(id)) favorites.add(id);
    notifyListeners();
  }

  void reorderFavorite(int oldIndex, int newIndex) {
    final id = favorites.removeAt(oldIndex);
    favorites.insert(newIndex, id);
    notifyListeners();
  }

  void removeFavorite(String id) {}
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
