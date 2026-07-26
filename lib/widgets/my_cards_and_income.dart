import 'package:flutter/material.dart';
import 'package:restext/widgets/incom_section.dart';
import 'package:restext/widgets/my_cards_%20and_transaction_section.dart';

class MyCardsAndIncome extends StatelessWidget {
  const MyCardsAndIncome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          MyCardsAndTransactionSection(),
          const SizedBox(height: 16),
          const IncomSection(),
        ],
      ),
    );
  }
}
