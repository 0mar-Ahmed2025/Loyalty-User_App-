import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthRepo {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> login(UserModel user) async {
    await _prefs?.setString('currentUser', jsonEncode(user.toJson()));
  }

  UserModel? getCurrentUser() {
    final userData = _prefs?.getString('currentUser');
    return userData != null ? UserModel.fromJson(jsonDecode(userData)) : null;
  }

  Future<void> logout() async {
    await _prefs?.remove('currentUser');
  }
}
