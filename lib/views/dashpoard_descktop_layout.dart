import 'package:flutter/material.dart';
import 'package:restext/widgets/all_expenses.dart';
import 'package:restext/widgets/custome_drawer.dart';
import 'package:restext/widgets/quick_invoice.dart';

class DashpoardDescktopLayout extends StatelessWidget {
  const DashpoardDescktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: const CustomeDrawer()),
        SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              children: [
              const  AllExpenses(),
                const SizedBox(height: 16),
                const QuickInvoice(),
              ],
            ),
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              children: [
                Expanded(child: AllExpenses()),
                const SizedBox(height: 16),
                Expanded(child: AllExpenses()),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
