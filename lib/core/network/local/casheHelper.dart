import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class AuthLocalDataSource {
  static  final GetStorage getStorage = GetStorage();
  /// Renamed: cacheData
  /// Saves any data (List or Map) by converting it to a JSON string first.
  static Future<void> cacheData({required dynamic data, required String key}) async {
    try {
      final String jsonString = json.encode(data);
      await getStorage.write(key, jsonString);
      debugPrint('==> Success: Cached data for key: [$key]');
    } catch (e) {
      debugPrint('==> Error caching data for [$key]: $e');
    }
  }

  /// Renamed: getCachedData
  /// Automatically detects if the stored data is a List or a Map.
  static Future<dynamic> getCachedData({required String key}) async {
    final rawData = getStorage.read(key);

    if (rawData == null) {
      debugPrint('==> Info: No data found for key: [$key]');
      return null;
    }

    try {
      // json.decode returns dynamic (either List<dynamic> or Map<String, dynamic>)
      return json.decode(rawData);
    } catch (e) {
      debugPrint('==> Error decoding data for key [$key]: $e');
      return null;
    }
  }

  /// Renamed: clearCacheByKey
  static Future<void> clearCacheByKey({required String key}) async {
    await getStorage.remove(key);
    debugPrint('==> Success: Cleared cache for: [$key]');
  }
static  Future<void> saveUser( {required data , required String boxName}) async {
    final boxNameJson = json.encode(data);
    await getStorage.write('$boxName', boxNameJson);
    debugPrint('User saved: $boxName');
  }

  static getUser({required String boxName}) async {
    final boxNameJson = getStorage.read('$boxName');
    debugPrint('Retrieved $boxName data: $boxName');
    if (boxNameJson != null) {
      try {
        final Map<String, dynamic> boxNameMap = json.decode(boxNameJson) as Map<String, dynamic>;
        return boxNameMap;
      } catch (e) {
        debugPrint('Error decoding $boxName data: $e');
        return null;
      }
    } else {
      debugPrint('No $boxName found in storage');
      return null;
    }
  }

  static  Future<void> removeUser({required String boxName}) async {
    await getStorage.remove('$boxName');
    debugPrint('User removed from storage');
  }
}
