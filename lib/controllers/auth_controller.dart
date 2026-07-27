import 'package:flutter/foundation.dart';

import '../models/employee_account.dart';
import '../services/app_database.dart';

enum UserRole { admin, employee }

class AuthController extends ChangeNotifier {
  AuthController(this._database);

  final AppDatabase _database;

  UserRole? _role;
  EmployeeAccount? _employee;
  String? _errorMessage;

  UserRole? get role => _role;
  EmployeeAccount? get employee => _employee;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _role != null;
  bool get isAdmin => _role == UserRole.admin;
  String get roleLabel =>
      _role == UserRole.admin ? 'Admin' : _employee?.name ?? 'Employee';

  Future<bool> loginEmployee({
    required String email,
    required String password,
  }) async {
    final account = await _database.findEmployeeByCredentials(
      email: email,
      password: password,
    );
    if (account == null) {
      _errorMessage = 'Invalid employee email or password.';
      notifyListeners();
      return false;
    }

    _employee = account;
    _role = UserRole.employee;
    _errorMessage = null;
    notifyListeners();
    return true;
  }

  bool loginAdmin({required String email, required String password}) {
    if (email.trim() == 'Admin' && password == '12345') {
      _role = UserRole.admin;
      _employee = null;
      _errorMessage = null;
      notifyListeners();
      return true;
    }

    _errorMessage = 'Invalid admin email or password.';
    notifyListeners();
    return false;
  }

  void logout() {
    _role = null;
    _employee = null;
    _errorMessage = null;
    notifyListeners();
  }
}
