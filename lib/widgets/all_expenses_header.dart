
import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';

class AllExpensesHeader extends StatelessWidget {
  const AllExpensesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('All Expenses', style: HelperRes.styleSemiBold16(context)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 208, 208, 208)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Text(
                'Monthly',
                style: HelperRes.styleMedium20(context).copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.keyboard_arrow_down,
                size: 24,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
