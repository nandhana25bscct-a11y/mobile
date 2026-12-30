import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouriteStore extends ChangeNotifier {
  FavouriteStore._();

  static final instance = FavouriteStore._();
  static const _storageKey = 'skillflow_favourite_courses';

  final Set<String> _titles = {};
  bool _loaded = false;

  Set<String> get titles => Set.unmodifiable(_titles);
  bool get loaded => _loaded;

  Future<void> load() async {
    if (_loaded) return;
    final preferences = await SharedPreferences.getInstance();
    _titles
      ..clear()
      ..addAll(preferences.getStringList(_storageKey) ?? const []);
    _loaded = true;
    notifyListeners();
  }

  bool contains(String title) => _titles.contains(title);

  Future<void> toggle(String title) async {
    if (_titles.contains(title)) {
      _titles.remove(title);
    } else {
      _titles.add(title);
    }
    notifyListeners();

    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(_storageKey, _titles.toList());
  }
}
