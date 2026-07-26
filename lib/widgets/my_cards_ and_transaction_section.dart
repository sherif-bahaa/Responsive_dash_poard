import 'package:flutter/material.dart';
import 'package:restext/widgets/incom_section.dart';
import 'package:restext/widgets/my_card_Section.dart';
import 'package:restext/widgets/transaction_history.dart';

class MyCardsAndTransactionSection extends StatelessWidget {
  const MyCardsAndTransactionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(children: [MyCardSection(), TransactionHistory()]),
    );
  }
}
