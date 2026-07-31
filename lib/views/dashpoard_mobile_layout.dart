import 'package:flutter/material.dart';
import 'package:restext/widgets/all_expenses_and_quick_invoice.dart';
import 'package:restext/widgets/incom_section.dart';
import 'package:restext/widgets/my_cards_%20and_transaction_section.dart';

class DashpoardMobileLayout extends StatelessWidget {
  const DashpoardMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 16),
          const AllExpensesAndQuickInvoice(),
          const SizedBox(height: 24),
          const MyCardsAndTransactionSection(),
          const SizedBox(height: 24),
          const IncomSection(),
        ],
      ),
    );
  }
}
