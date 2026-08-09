import 'package:flutter/foundation.dart';

import '../../../core/database/app_database.dart';
import '../models/user_profile.dart';

class AuthProvider extends ChangeNotifier {
  UserProfile? _user;
  bool _isLoading = false;
  String? _error;

  UserProfile? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void initFromDatabase(String? userId) {
    if (userId != null) {
      final userModel = AppDatabase.getUser(userId);
      if (userModel != null) {
        _user = UserProfile(
          id: userModel.id,
          name: userModel.name,
          email: userModel.email,
          phone: userModel.phone,
          avatarUrl: userModel.avatarUrl,
        );
        notifyListeners();
      }
    }
  }

  Future<bool> loginWithEmail(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));

    final userModel = await AppDatabase.login(email: email, password: password);

    if (userModel == null) {
      _error = 'Invalid email or password. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _user = UserProfile(
      id: userModel.id,
      name: userModel.name,
      email: userModel.email,
      phone: userModel.phone,
      avatarUrl: userModel.avatarUrl,
    );

    await AppDatabase.setCurrentUserId(userModel.id);

    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));

    final existingUsers = AppDatabase.getAllUsers();
    final emailExists = existingUsers.any((u) => u.email == email);

    if (emailExists) {
      _error = 'An account with this email already exists.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final userModel = await AppDatabase.register(
      name: name,
      email: email,
      password: password,
    );

    if (userModel == null) {
      _error = 'Registration failed. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _user = UserProfile(
      id: userModel.id,
      name: userModel.name,
      email: userModel.email,
    );

    await AppDatabase.setCurrentUserId(userModel.id);

    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _user = null;
    await AppDatabase.setCurrentUserId(null);
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? avatarUrl,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (_user != null) {
      _user = _user!.copyWith(
        name: name,
        phone: phone,
        avatarUrl: avatarUrl,
      );

      final userModel = AppDatabase.getUser(_user!.id);
      if (userModel != null) {
        if (name != null) userModel.name = name;
        if (phone != null) userModel.phone = phone;
        if (avatarUrl != null) userModel.avatarUrl = avatarUrl;
        await AppDatabase.updateUser(userModel);
      }

      notifyListeners();
    }
  }
}
