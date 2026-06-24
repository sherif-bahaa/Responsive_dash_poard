import 'package:flutter/material.dart';

import 'package:restext/widgets/all_expenses_header.dart';

import 'package:restext/widgets/list_view_all_expenses.dart';

class AllExpenses extends StatelessWidget {
  const AllExpenses({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: const AllExpensesHeader(),
            ),
            const SizedBox(height: 16),
            const ListViewAllExpenses(),
          ],
        ),
      ),
    );
  }
}
