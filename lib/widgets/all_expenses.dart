import 'package:flutter/material.dart';
import 'package:restext/core/App_assets.dart';
import 'package:restext/widgets/all_expenses_header.dart';
import 'package:restext/widgets/card_expenses.dart';

class AllExpenses extends StatelessWidget {
  const AllExpenses({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Container(
        //color: Colors.white,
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
            const CardExpenses(image: Assets.imagesIncome),
          ],
        ),
      ),
    );
  }
}
