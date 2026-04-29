import 'package:flutter/material.dart';
import '../models/expenses.dart';
import '../widgets/expense_tile.dart';
import 'add_expense.dart';
import 'edit_expense.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Expense> expenses = [];

  double get totalExpenses => expenses.fold(0, (sum, e) => sum + e.amount);
  double get balance => 30000 - totalExpenses;

  void addExpense(Expense e) => setState(() => expenses.add(e));
  void deleteExpense(int i) => setState(() => expenses.removeAt(i));
  void updateExpense(int i, Expense e) => setState(() => expenses[i] = e);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budgetra'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: currentIndex == 0 ? buildHomePage() : HistoryScreen(expenses: expenses),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.green,
        onTap: (i) => setState(() => currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddExpenseScreen()),
          );
          if (result != null) addExpense(result);
        },
      ),
    );
  }

  Widget buildHomePage() {
    return Column(
      children: [
        // Balance Card
        Container(
          width: double.infinity,
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Total Balance',
                  style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 4),
              Text(
                '₱${balance.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Total Expenses: ₱${totalExpenses.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),

        // Expenses List
        Expanded(
          child: expenses.isEmpty
              ? const Center(child: Text('No expenses yet. Tap + to add one!'))
              : ListView.builder(
                  itemCount: expenses.length,
                  itemBuilder: (context, index) {
                    return ExpenseTile(
                      expense: expenses[index],
                      onDelete: () => deleteExpense(index),
                      onEdit: () async {
                        final updated = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                EditExpenseScreen(expense: expenses[index]),
                          ),
                        );
                        if (updated != null) updateExpense(index, updated);
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}