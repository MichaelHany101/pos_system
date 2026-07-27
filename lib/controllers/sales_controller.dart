import 'package:flutter/foundation.dart';

import '../models/sale.dart';
import '../services/app_database.dart';

class SalesController extends ChangeNotifier {
  SalesController(this._database);

  final AppDatabase _database;

  List<Sale> _sales = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Sale> get sales => List.unmodifiable(_sales);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  double get revenue => _sales.fold(0, (total, sale) => total + sale.total);
  double get profit => _sales.fold(0, (total, sale) => total + sale.profit);

  Map<DateTime, List<Sale>> get salesByDay {
    final grouped = <DateTime, List<Sale>>{};
    for (final sale in _sales) {
      final key = DateTime(
        sale.createdAt.year,
        sale.createdAt.month,
        sale.createdAt.day,
      );
      grouped.putIfAbsent(key, () => []).add(sale);
    }
    return grouped;
  }

  Future<void> loadSales() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _sales = await _database.fetchSales(
        from: DateTime.now().subtract(const Duration(days: 60)),
      );
    } catch (error) {
      _errorMessage = 'Could not load sales.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
