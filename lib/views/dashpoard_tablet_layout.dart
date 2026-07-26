import 'package:flutter/material.dart';
import 'package:restext/widgets/all_expenses_and_quick_invoice.dart';
import 'package:restext/widgets/custome_drawer.dart';

class DashpoardTabletLayout extends StatelessWidget {
  const DashpoardTabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: const CustomeDrawer()),
        SizedBox(width: 16),
        Expanded(flex: 3, child: AllExpensesAndQuickInvoice()),
        SizedBox(width: 16),
        // Expanded(flex: 2, child: const MyCardsAndIncome()),
        // SizedBox(width: 16),
      ],
    );
  }
}
