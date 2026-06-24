import 'package:flutter/material.dart';
import 'package:restext/core/App_assets.dart';
import 'package:restext/models/card_expenses_model.dart';

import 'package:restext/widgets/all_expenses_item.dart';

class ListViewAllExpenses extends StatefulWidget {
  const ListViewAllExpenses({super.key});

  @override
  State<ListViewAllExpenses> createState() => _ListViewAllExpensesState();
}

class _ListViewAllExpensesState extends State<ListViewAllExpenses> {
  final List<CardExpensesModel> cardInfoList = const [
    CardExpensesModel(
      image: Assets.imagesMoneys,
      title: "Expense",
      date: "april 2026",
      price: r'$2000',
    ),

    CardExpensesModel(
      image: Assets.imagesIncome,
      title: "Income",
      date: "april 2026",
      price: r'$5000',
    ),

    CardExpensesModel(
      image: Assets.imagesCardSend,
      title: "Expense",
      date: "april 2026",
      price: r'$2000',
    ),
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: cardInfoList.asMap().entries.map((e) {
        int index = e.key;
        var item = e.value;
        if (index == 1) {
          return Expanded(
            child: GestureDetector(
              onTap: () {
                updateSelectedIndex(index);
              },
              child: AllExpensesItem(
                cardInfo: item,
                isActive: selectedIndex == index,
              ),
            ),
          );
        } else {
          return Expanded(
            child: GestureDetector(
              onTap: () {
                updateSelectedIndex(index);
              },
              child: AllExpensesItem(
                cardInfo: item,
                isActive: selectedIndex == index,
              ),
            ),
          );
        }
      }).toList(),
    );
  }

  void updateSelectedIndex(int index) {
    setState(() {
      selectedIndex = index;
    });
  }
}
