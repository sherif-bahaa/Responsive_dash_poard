import 'package:flutter/material.dart';
import 'package:restext/widgets/custome_dot_indicator.dart';

class ListDoteIndecator extends StatelessWidget {
  const ListDoteIndecator({super.key, required this.currentPage});
  final int currentPage;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: CustomeDotIndicator(isActive: index == currentPage),
        );
      }),
    );
  }
}
