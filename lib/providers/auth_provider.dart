import 'package:dummy_app/models/user.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  String? _token;
  // ignore: unused_field
  User? _user;

  // token getter
  String? get token => _token;

  // method to check if authenticaten
  bool get isAuthenticated => _token != null;

  // save token after login
  Future<void> login(String token, User user) async {
    _token = token;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt_token', token);
    await prefs.setString('user', user as String);
    notifyListeners();
  }

  // load token on app start
  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('jwt_token');
    if (_token != null) {
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _token = null;
    _user = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
    await prefs.remove('user');
    notifyListeners();
  }
}
