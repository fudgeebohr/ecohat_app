import 'package:flutter/material.dart';
import 'package:ecohat_app/models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserProfile? _currentUser;

  UserProfile? get currentUser => _currentUser;

  void login(String id, String password) {
    // Simple logic: if ID starts with 'admin', they are an admin
    if (id.startsWith('admin')) {
      _currentUser = UserProfile(studentNumber: id, role: 'admin');
    } else {
      _currentUser = UserProfile(studentNumber: id, role: 'student', points: 150);
    }
    notifyListeners();
  }

  void deductPoints(int amount) {
    if (_currentUser != null && _currentUser!.points >= amount) {
      _currentUser!.points -= amount;
      notifyListeners();
    }
  }
}