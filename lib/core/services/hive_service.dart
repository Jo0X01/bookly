import 'package:hive_flutter/hive_flutter.dart';

class TypedHiveBoxConfig<T> {
  final String name;

  TypedHiveBoxConfig(this.name);

  Future<void> open() async {
    if (Hive.isBoxOpen(name)) return;

    try {
      await Hive.openBox<T>(name);
    } catch (e) {
      if (Hive.isBoxOpen(name)) {
        await Hive.box<T>(name).close();
      }
      await Hive.deleteBoxFromDisk(name);
      await Hive.openBox<T>(name);
    }
  }
}

class HiveService {
  List<TypedHiveBoxConfig> boxes;
  HiveService(this.boxes);

  Future<void> init({List<TypeAdapter>? adapters}) async {
    await Hive.initFlutter();
    _registerAdapters(adapters);
    for (var box in boxes) {
      await box.open();
    }
  }

  Future<void> putAll<T>(Map<String, T> entries, [String? boxName]) async {
    _box<T>(boxName).putAll(entries);
  }

  Future<void> addAll<T>(List<T> entries, [String? boxName]) async {
    _box<T>(boxName).addAll(entries);
  }

  Future<void> clear<T>([String? boxName]) async {
    _box<T>(boxName).clear();
  }

  Future<void> put<T>(String? key, T? value, [String? boxName]) async {
    if (value == null || key == null) return;
    await _box<T>(boxName).put(key, value);
  }

  Future<bool> putIfAbsent<T>(String? key, T? value, [String? boxName]) async {
    if (value == null || key == null) return false;
    final box = _box<T>(boxName);
    if (!box.containsKey(key)) {
      await box.put(key, value);
      return true;
    }
    return false;
  }

  T? get<T>(String key, [String? boxName]) {
    return _box<T>(boxName).get(key);
  }

  Future<List<T>> getAll<T>([
    String? boxName,
    bool Function(T)? callback,
  ]) async {
    final box = _box<T>(boxName);

    final result = box.values.whereType<T>();
    if (callback != null) {
      return result.where(callback).toList();
    }
    return result.toList();
  }

  Future<bool> delete<T>(String? key, [String? boxName]) async {
    if (key == null) return false;
    final box = _box<T>(boxName);
    if (box.containsKey(key)) {
      await box.delete(key);
      return true;
    }
    return false;
  }

  Box<T> _box<T>(String? boxName) => Hive.box<T>(boxName ?? boxes[0].name);

  Future<Box<T>> _openBox<T>(String boxName) async {
    try {
      return await Hive.openBox<T>(boxName);
    } catch (e) {
      await Hive.deleteBoxFromDisk(boxName);
      return await Hive.openBox<T>(boxName);
    }
  }

  void _registerAdapters<T>(List<TypeAdapter<T>>? adapters) {
    if (adapters != null) {
      for (final adapter in adapters) {
        if (!Hive.isAdapterRegistered(adapter.typeId)) {
          Hive.registerAdapter<T>(adapter);
        }
      }
    }
  }
}
