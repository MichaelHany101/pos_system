import 'package:flutter/foundation.dart';

import '../models/employee_account.dart';
import '../services/app_database.dart';

class EmployeeController extends ChangeNotifier {
  EmployeeController(this._database);

  final AppDatabase _database;

  List<EmployeeAccount> _employees = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<EmployeeAccount> get employees => List.unmodifiable(_employees);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadEmployees() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _employees = await _database.fetchEmployees();
    } catch (_) {
      _errorMessage = 'Could not load employees.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveEmployee(EmployeeAccount employee) async {
    if (employee.id == null) {
      await _database.insertEmployee(employee);
    } else {
      await _database.updateEmployee(employee);
    }
    await loadEmployees();
  }

  Future<void> deleteEmployee(int employeeId) async {
    await _database.deleteEmployee(employeeId);
    await loadEmployees();
  }
}
