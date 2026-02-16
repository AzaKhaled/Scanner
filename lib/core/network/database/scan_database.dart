import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:scaner/core/models/scan_result.dart';

class ScanDatabase {
  static const String _key = 'scan_history';

  Future<void> saveScan(Scan scan) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getAllScans();
    history.insert(0, scan);

    if (history.length > 50) {
      history.removeRange(50, history.length);
    }

    final jsonList = history.map((e) => e.toJson()).toList();
    await prefs.setString(_key, json.encode(jsonList));
  }

  Future<List<Scan>> getAllScans() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);

    if (jsonString == null) return [];

    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => Scan.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> deleteScan(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getAllScans();

    history.removeWhere((scan) => scan.id == id);

    final jsonList = history.map((scan) => scan.toJson()).toList();
    await prefs.setString(_key, json.encode(jsonList));
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
