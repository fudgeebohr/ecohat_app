import 'package:flutter/material.dart';
import 'package:ecohat_app/models/user_model.dart';
import 'package:ecohat_app/models/transaction_model.dart';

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

  final List<TransactionRecord> _history = [];

  List<TransactionRecord> get history => _history;

  void addTransaction(String name, int pts, String type) {
    _history.insert(0, TransactionRecord(
      itemName: name,
      points: pts,
      date: DateTime.now(),
      type: type,
    ));
    notifyListeners();
  }

  void deductPoints(int amount) {
    if (_currentUser != null && _currentUser!.points >= amount) {
      _currentUser!.points -= amount;
      notifyListeners();
    }
  }
}