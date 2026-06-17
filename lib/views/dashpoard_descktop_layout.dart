import 'package:flutter/material.dart';
import 'package:restext/widgets/all_expenses.dart';
import 'package:restext/widgets/custome_drawer.dart';

class DashpoardDescktopLayout extends StatelessWidget {
  const DashpoardDescktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: const CustomeDrawer()),
        SizedBox(width: 32),
        Expanded(
          flex: 2,
          child: Column(
            children: [
              Expanded(child: AllExpenses()),
              const SizedBox(height: 32),
              Expanded(child: AllExpenses()),
            ],
          ),
        ),
      ],
    );
  }
}
