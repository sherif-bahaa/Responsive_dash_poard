import 'package:flutter/material.dart';

import 'package:restext/models/card_expenses_model.dart';
import 'package:restext/widgets/active_and%20inActive_card_expenses.dart';

class AllExpensesItem extends StatelessWidget {
  const AllExpensesItem({super.key, required this.cardInfo, required this.isActive});
  final CardExpensesModel cardInfo;
  final bool isActive ;
  @override
  Widget build(BuildContext context) {
    return isActive 
        ? ActiveCardExpenses(cardInfo: cardInfo)
        : InActiveExpensesItem(cardInfo: cardInfo);
  }
}


