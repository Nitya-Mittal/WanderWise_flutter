import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../providers/trip_provider.dart';
import '../utils/app_theme.dart';
import '../utils/helpers.dart';
import '../utils/constants.dart';

class TripBudgetScreen extends StatelessWidget {
  const TripBudgetScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<TripProvider, ExpenseProvider>(
        builder: (context, tripProvider, expenseProvider, _) {
          final trip = tripProvider.selectedTrip;
          if (trip == null) {
            return const Center(child: Text('Trip not found'));
          }

          final categoryExpenses = expenseProvider.expensesByCategory;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Budget Overview Card
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Budget Status',
                          style: TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Total Budget', style: TextStyle(color: AppColors.textTertiary, fontSize: AppFontSize.xs)),
                                const SizedBox(height: 4),
                                Text(NumberUtils.formatCurrency(trip.budget), style: const TextStyle(fontSize: AppFontSize.xl, fontWeight: FontWeight.w700)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text('Spent', style: TextStyle(color: AppColors.textTertiary, fontSize: AppFontSize.xs)),
                                const SizedBox(height: 4),
                                Text(NumberUtils.formatCurrency(trip.totalExpenses), style: const TextStyle(fontSize: AppFontSize.xl, fontWeight: FontWeight.w700, color: AppColors.primary)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text('Remaining', style: TextStyle(color: AppColors.textTertiary, fontSize: AppFontSize.xs)),
                                const SizedBox(height: 4),
                                Text(
                                  NumberUtils.formatCurrency(trip.remainingBudget),
                                  style: TextStyle(fontSize: AppFontSize.xl, fontWeight: FontWeight.w700, color: trip.remainingBudget > 0 ? AppColors.success : AppColors.error),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: trip.budgetPercentage / 100,
                                  minHeight: 8,
                                  backgroundColor: AppColors.surfaceVariant,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    trip.budgetPercentage > 80 ? AppColors.error : AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Text(
                              NumberUtils.formatPercentage(trip.budgetPercentage),
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Category Breakdown
                const Text(
                  'Expenses by Category',
                  style: TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: AppSpacing.md),
                ...expenseCategories.map((category) {
                  final categoryTotal = expenseProvider.getCategoryTotal(category);
                  final percentage = categoryTotal > 0 ? (categoryTotal / trip.budget) * 100 : 0.0;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.surfaceVariant),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(getExpenseCategoryIcon(category), style: const TextStyle(fontSize: 20)),
                                  const SizedBox(width: AppSpacing.sm),
                                  Text(category, style: const TextStyle(fontWeight: FontWeight.w600)),
                                ],
                              ),
                              Text(
                                NumberUtils.formatCurrency(categoryTotal),
                                style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: percentage / 100,
                              minHeight: 6,
                              backgroundColor: AppColors.surfaceVariant,
                              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
