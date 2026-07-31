import 'package:flutter/material.dart';
import 'package:restext/widgets/all_expenses_and_quick_invoice.dart';
import 'package:restext/widgets/custome_drawer.dart';
import 'package:restext/widgets/incom_section.dart';
import 'package:restext/widgets/my_cards_%20and_transaction_section.dart';

class DashpoardTabletLayout extends StatelessWidget {
  const DashpoardTabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 2, child: const CustomeDrawer()),
        SizedBox(width: 16),
        Expanded(
          flex: 4,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const AllExpensesAndQuickInvoice(),
                const SizedBox(height: 24),
                const MyCardsAndTransactionSection(),
                const SizedBox(height: 24),
                const IncomSection(),
              ],
            ),
          ),
        ),
        SizedBox(width: 16),
        // Expanded(flex: 2, child: const MyCardsAndIncome()),
        // SizedBox(width: 16),
      ],
    );
  }
}
