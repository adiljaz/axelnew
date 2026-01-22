import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String authBoxName = 'auth_box';
  static const String settingsBoxName = 'settings_box';
  static const String todosBoxName = 'todos_box';
  static const String cacheBoxName = 'cache_box';

  Future<void> initialize() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox(authBoxName),
      Hive.openBox(settingsBoxName),
      Hive.openBox(todosBoxName),
      Hive.openBox(cacheBoxName),
    ]);
  }

  Box get authBox => Hive.box(authBoxName);
  Box get settingsBox => Hive.box(settingsBoxName);
  Box get todosBox => Hive.box(todosBoxName);
  Box get cacheBox => Hive.box(cacheBoxName);

  Future<void> clearTodosCache() async {
    await todosBox.clear();
    await cacheBox.clear();
    // Also clear any other cached data
    await Hive.deleteBoxFromDisk('api_cache');
    await Hive.deleteBoxFromDisk('image_cache');
  }
}
