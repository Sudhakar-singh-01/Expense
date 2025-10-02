import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import '../models/category.dart';
import '../providers/expenses_provider.dart';

class NewExpense extends ConsumerStatefulWidget {
  const NewExpense({super.key});

  @override
  ConsumerState<NewExpense> createState() => _NewExpenseState();
}

class _NewExpenseState extends ConsumerState<NewExpense> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.food;

  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: now,
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  Future<void> _confirmUseTodayDate() async {
    final now = DateTime.now();
    final shouldUseToday = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("No date selected"),
        content: Text(
          "Do you want to use today’s date (${now.toLocal().toString().split(" ")[0]})?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text("Yes"),
          ),
        ],
      ),
    );

    if (shouldUseToday == true) {
      setState(() {
        _selectedDate = now;
      });
    }
  }

  void _submitExpense() async {
    final enteredTitle = _titleController.text.trim();
    final enteredAmount = double.tryParse(_amountController.text);

    if (enteredTitle.isEmpty || enteredAmount == null || enteredAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter valid details")),
      );
      return;
    }

    // ✅ If no date selected, ask confirmation
    if (_selectedDate == null) {
      await _confirmUseTodayDate();
    }

    if (_selectedDate == null) {
      // User cancelled confirmation also
      return;
    }

    final newExpense = Expense(
      title: enteredTitle,
      amount: enteredAmount,
      date: _selectedDate!,
      category: _selectedCategory,
    );

    ref.read(expensesProvider.notifier).addExpense(newExpense);

    Navigator.of(context).pop(); // form close after adding
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: "Title"),
          ),
          TextField(
            controller: _amountController,
            decoration: const InputDecoration(labelText: "Amount"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  _selectedDate == null
                      ? "No Date Selected"
                      : "Picked Date: ${_selectedDate!.toLocal()}".split(
                          ' ',
                        )[0],
                ),
              ),
              TextButton(
                onPressed: _presentDatePicker,
                child: const Text("Choose Date"),
              ),
            ],
          ),
          DropdownButton<Category>(
            value: _selectedCategory,
            onChanged: (value) {
              if (value == null) return;
              setState(() {
                _selectedCategory = value;
              });
            },
            items: Category.values
                .map(
                  (cat) => DropdownMenuItem(
                    value: cat,
                    child: Text(cat.name.toUpperCase()),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _submitExpense,
            child: const Text("Add Expense"),
          ),
        ],
      ),
    );
  }
}
