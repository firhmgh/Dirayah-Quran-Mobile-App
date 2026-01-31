import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserController with ChangeNotifier {
  final UserService _userService = UserService();
  UserModel? currentUser;

  Future<void> loadCurrentUser() async {
    // Bisa diisi jika mau auto-load dari SharedPreferences atau Firebase
  }

  Future<void> login(String email, String password) async {
    final user = await _userService.loginUser(email: email, password: password);
    currentUser = user;
    notifyListeners();
  }

  Future<void> register(String name, String email, String password) async {
    final user = await _userService.registerUser(
      name: name,
      email: email,
      password: password,
    );
    currentUser = user;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _userService.signOut();
    currentUser = null;
    notifyListeners();
  }
}
