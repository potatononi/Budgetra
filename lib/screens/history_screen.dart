import 'package:flutter/material.dart';
import '../models/expenses.dart';

class HistoryScreen extends StatelessWidget {
  final List<Expense> expenses;

  const HistoryScreen({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return const Center(child: Text('No transaction history yet.'));
    }

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        // Show newest first
        final expense = expenses[expenses.length - 1 - index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.receipt, color: Colors.white),
            ),
            title: Text(expense.title),
            subtitle: Text('${expense.category} • ${expense.date}'),
            trailing: Text(
              '-₱${expense.amount.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}