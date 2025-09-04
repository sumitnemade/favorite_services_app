import 'package:get_it_lazyload/get_it_lazyload.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/di/injection_container.dart';

class ServicesLocalDataSource {
  static const String _favoritesBoxName = 'favorites';
  static Box<int>? _favoritesBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    _favoritesBox = await Hive.openBox<int>(_favoritesBoxName);
  }

  Future<void> addToFavorites(int serviceId) async {
    await _favoritesBox?.put(serviceId, serviceId);
  }

  Future<void> removeFromFavorites(int serviceId) async {
    await _favoritesBox?.delete(serviceId);
  }

  Future<bool> isFavorite(int serviceId) async {
    return _favoritesBox?.containsKey(serviceId) ?? false;
  }

  Future<List<int>> getFavoriteIds() async {
    return _favoritesBox?.keys.cast<int>().toList() ?? [];
  }

  Future<void> clearFavorites() async {
    await _favoritesBox?.clear();
  }

  Future<void> close() async {
    await _favoritesBox?.close();
  }

  static ServicesLocalDataSource get() {
    return getIt.getOrRegister<ServicesLocalDataSource>(
      () => ServicesLocalDataSource(),
      RegisterAs.singleton,
    );
  }
}
