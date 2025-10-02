import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/chart/chart.dart';
import 'widgets/expenses_list.dart';
import 'widgets/new_expense.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const Expenses(),
    );
  }
}

class Expenses extends StatelessWidget {
  const Expenses({super.key});

  void _openAddExpenseOverlay(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => const Padding(
        padding: EdgeInsets.only(bottom: 32, left: 16, right: 16, top: 16),
        child: NewExpense(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        actions: [
          IconButton(
            onPressed: () => _openAddExpenseOverlay(context),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: const [
          Chart(),
          Expanded(child: ExpensesList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddExpenseOverlay(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
