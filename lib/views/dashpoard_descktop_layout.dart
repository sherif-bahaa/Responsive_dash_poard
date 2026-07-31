import 'package:flutter/material.dart';

import 'package:restext/widgets/all_expenses_and_quick_invoice.dart';
import 'package:restext/widgets/custome_drawer.dart';
import 'package:restext/widgets/my_cards_and_income.dart';

class DashpoardDescktopLayout extends StatelessWidget {
  const DashpoardDescktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 2, child: const CustomeDrawer()),
        SizedBox(width: 16),
        Expanded(flex: 4, child: AllExpensesAndQuickInvoice()),
        SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.only(top: 35.0),
            child: const MyCardsAndIncome(),
          ),
        ),
        SizedBox(width: 16),
      ],
    );
  }
}
