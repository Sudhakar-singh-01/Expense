import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import '../providers/expenses_provider.dart';

class ExpensesList extends ConsumerWidget {
  const ExpensesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expensesProvider);

    if (expenses.isEmpty) {
      return const Center(child: Text("No expenses added yet!"));
    }

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, index) {
        final expense = expenses[index];
        return Dismissible(
          key: ValueKey(expense),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            ref.read(expensesProvider.notifier).removeExpense(expense);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text("Expense deleted"),
                action: SnackBarAction(
                  label: "Undo",
                  onPressed: () {
                    ref.read(expensesProvider.notifier).addExpense(expense);
                  },
                ),
              ),
            );
          },
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: ListTile(
            title: Text(expense.title),
            subtitle: Text(
              "${expense.amount.toStringAsFixed(2)} • ${expense.date.toLocal().toString().split(' ')[0]}",
            ),
          ),
        );
      },
    );
  }
}
