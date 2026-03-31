import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/index.dart';
import '../services/database_service.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> _expenses = [];
  List<Expense> _tripExpenses = [];
  bool _isLoading = false;

  // Getters
  List<Expense> get expenses => _expenses;
  List<Expense> get tripExpenses => _tripExpenses;
  bool get isLoading => _isLoading;

  // Get expenses grouped by category
  Map<String, List<Expense>> get expensesByCategory {
    final map = <String, List<Expense>>{};
    for (var expense in _tripExpenses) {
      map.putIfAbsent(expense.category, () => []);
      map[expense.category]!.add(expense);
    }
    return map;
  }

  // Load all expenses
  Future<void> loadExpenses() async {
    _isLoading = true;
    notifyListeners();

    try {
      _expenses = DatabaseService.getAllExpenses();
    } catch (e) {
      print('Error loading expenses: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load expenses for specific trip
  Future<void> loadTripExpenses(String tripId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _tripExpenses = DatabaseService.getExpensesByTrip(tripId);
    } catch (e) {
      print('Error loading trip expenses: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add expense
  Future<void> addExpense(Expense expense) async {
    try {
      final newExpense = expense.copyWith(id: const Uuid().v4());
      await DatabaseService.addExpense(newExpense);
      _expenses.add(newExpense);
      if (newExpense.tripId != null) {
        _tripExpenses.add(newExpense);
      }
      notifyListeners();
    } catch (e) {
      print('Error adding expense: $e');
      rethrow;
    }
  }

  // Update expense
  Future<void> updateExpense(Expense expense) async {
    try {
      await DatabaseService.updateExpense(expense);
      final index = _expenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        _expenses[index] = expense;
      }
      final tripIndex = _tripExpenses.indexWhere((e) => e.id == expense.id);
      if (tripIndex != -1) {
        _tripExpenses[tripIndex] = expense;
      }
      notifyListeners();
    } catch (e) {
      print('Error updating expense: $e');
      rethrow;
    }
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    try {
      await DatabaseService.deleteExpense(expenseId);
      _expenses.removeWhere((e) => e.id == expenseId);
      _tripExpenses.removeWhere((e) => e.id == expenseId);
      notifyListeners();
    } catch (e) {
      print('Error deleting expense: $e');
      rethrow;
    }
  }

  // Get total by category for trip
  double getCategoryTotal(String category) {
    return _tripExpenses
        .where((e) => e.category == category)
        .fold(0, (sum, e) => sum + e.amount);
  }
}
