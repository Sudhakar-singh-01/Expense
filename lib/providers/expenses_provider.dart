import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';

class ExpensesNotifier extends Notifier<List<Expense>> {
  @override
  List<Expense> build() => [];

  void addExpense(Expense expense) {
    state = [...state, expense];
  }

  void removeExpense(Expense expense) {
    state = state.where((e) => e != expense).toList();
  }
}

final expensesProvider = NotifierProvider<ExpensesNotifier, List<Expense>>(
  ExpensesNotifier.new,
);
