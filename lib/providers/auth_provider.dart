import 'package:flutter/material.dart';
import 'package:rentify/models/app_user.dart';
import 'package:rentify/data/mock_users.dart';

class AuthProvider extends ChangeNotifier {
  final List<AppUser> _users = List.of(mockUsers);

  final Map<String, String> _passwords = {
    for (final user in mockUsers) user.email: 'Rentify123',
  };

  AppUser? _currentUser;

  AppUser? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  bool login(String email, String password) {
    final normalizedEmail = email.trim().toLowerCase();

    for (final user in _users) {
      if (user.email == normalizedEmail &&
          _passwords[normalizedEmail] == password) {
        _currentUser = user;
        notifyListeners();
        return true;
      }
    }

    return false;
  }

  bool register({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();

    if (_users.any((user) => user.email == normalizedEmail)) {
      return false;
    }

    final user = AppUser(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      email: normalizedEmail,
      phone: phone.trim(),
    );

    _users.add(user);
    _passwords[normalizedEmail] = password;
    _currentUser = user;

    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
