import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

// 🔹 Cache Service
// ✔ API data
// ✔ offline-first
// ✔ TTL support
// ✔ memory + disk hybrid

class CacheService {
  CacheService._();

  static SharedPreferences? _prefs;

  /// In-memory cache (fast access)
  static final Map<String, dynamic> _memory = {};

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    if (_prefs == null) {
      throw Exception("CacheService not initialized");
    }
    return _prefs!;
  }

  // =========================
  // 🔹 INTERNAL CACHE MODEL
  // =========================

  static Map<String, dynamic> _wrap(dynamic value, int? ttlMinutes) {
    return {
      "data": value,
      "expiry": ttlMinutes == null
          ? null
          : DateTime.now()
          .add(Duration(minutes: ttlMinutes))
          .millisecondsSinceEpoch,
    };
  }

  static bool _isExpired(int? expiry) {
    if (expiry == null) return false;
    return DateTime.now().millisecondsSinceEpoch > expiry;
  }

  // =========================
  // 🔹 SET CACHE
  // =========================

  static Future<void> set(
      String key,
      dynamic value, {
        int? ttlMinutes,
      }) async {
    final wrapped = _wrap(value, ttlMinutes);

    _memory[key] = value;

    await _instance.setString(key, jsonEncode(wrapped));
  }

  // =========================
  // 🔹 GET CACHE
  // =========================

  static T? get<T>(String key) {
    // 1. memory
    if (_memory.containsKey(key)) {
      return _memory[key] as T?;
    }

    // 2. disk
    final raw = _instance.getString(key);
    if (raw == null) return null;

    final json = jsonDecode(raw);

    final expiry = json["expiry"];
    if (_isExpired(expiry)) {
      remove(key);
      return null;
    }

    final data = json["data"];

    _memory[key] = data;

    return data as T?;
  }

  // =========================
  // 🔹 REMOVE
  // =========================

  static Future<void> remove(String key) async {
    _memory.remove(key);
    await _instance.remove(key);
  }

  // =========================
  // 🔹 CLEAR ALL CACHE
  // =========================

  static Future<void> clear() async {
    _memory.clear();
    await _instance.clear();
  }

  // =========================
  // 🔹 OFFLINE-FIRST FETCH
  // =========================

  static Future<T> fetch<T>({
    required String key,
    required Future<T> Function() apiCall,
    int? ttlMinutes,
  }) async {
    try {
      final result = await apiCall();

      await set(key, result, ttlMinutes: ttlMinutes);

      return result;
    } catch (_) {
      final cached = get<T>(key);

      if (cached != null) return cached;

      rethrow;
    }
  }
}