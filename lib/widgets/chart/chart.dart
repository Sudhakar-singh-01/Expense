import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/category.dart';
import '../../providers/expenses_provider.dart';

class Chart extends ConsumerWidget {
  const Chart({super.key});

  double _calculateCategoryPercentage(
    List expenses,
    Category category,
    double total,
  ) {
    if (total == 0) return 0;
    final categoryTotal = expenses
        .where((e) => e.category == category)
        .fold(0.0, (sum, e) => sum + e.amount);
    return (categoryTotal / total) * 100;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expensesProvider);
    final total = expenses.fold(0.0, (sum, e) => sum + e.amount);

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: Category.values.map((cat) {
            final percentage = _calculateCategoryPercentage(
              expenses,
              cat,
              total,
            );
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${percentage.toStringAsFixed(0)}%'),
                const SizedBox(height: 6),
                SizedBox(
                  height: 60,
                  child: RotatedBox(
                    quarterTurns: -1,
                    child: LinearProgressIndicator(
                      value: percentage / 100,
                      minHeight: 10,
                      backgroundColor: Colors.grey.shade300,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(cat.name),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
