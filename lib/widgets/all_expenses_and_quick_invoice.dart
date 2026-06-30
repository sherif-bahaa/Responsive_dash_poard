import 'package:flutter/material.dart';
import 'package:restext/widgets/all_expenses.dart';
import 'package:restext/widgets/quick_invoice.dart';

class AllExpensesAndQuickInvoice extends StatelessWidget {
  const AllExpensesAndQuickInvoice({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const AllExpenses(),
            const SizedBox(height: 16),
            const QuickInvoice(),
          ],
        ),
      ),
    );
  }
}
