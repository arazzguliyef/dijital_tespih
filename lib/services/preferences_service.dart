import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _keyCounter = 'gelismis_counter';
  static const String _keyStage = 'gelismis_stage';

  Future<void> saveAdvancedState(int counter, int stage) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyCounter, counter);
    await prefs.setInt(_keyStage, stage);
  }

  Future<Map<String, int>> loadAdvancedState() async {
    final prefs = await SharedPreferences.getInstance();
    final counter = prefs.getInt(_keyCounter) ?? 0;
    final stage = prefs.getInt(_keyStage) ?? 0;
    return {'counter': counter, 'stage': stage};
  }

  Future<void> clearAdvancedState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyCounter);
    await prefs.remove(_keyStage);
  }
}
