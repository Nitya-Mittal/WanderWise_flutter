import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/expense_item.dart';
import 'add_expense_screen.dart';

class TripExpensesScreen extends StatelessWidget {
  const TripExpensesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ExpenseProvider>(
        builder: (context, expenseProvider, _) {
          if (expenseProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (expenseProvider.tripExpenses.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.receipt_long, size: 64, color: AppColors.textTertiary),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    'No expenses yet',
                    style: TextStyle(fontSize: AppFontSize.lg, color: AppColors.textSecondary),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: expenseProvider.tripExpenses.length,
            itemBuilder: (context, index) {
              final expense = expenseProvider.tripExpenses[index];
              return ExpenseItem(
                expense: expense,
                onTap: () {
                  // Navigate to edit expense
                },
                onDelete: () {
                  expenseProvider.deleteExpense(expense.id);
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }
}
