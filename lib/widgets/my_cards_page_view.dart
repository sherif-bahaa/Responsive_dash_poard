import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';

import 'package:restext/widgets/my_real_card.dart';

class MyCardsPageView extends StatelessWidget {
  const MyCardsPageView({super.key, required this.pageController});
  final PageController pageController;
  @override
  Widget build(BuildContext context) {
    return ExpandablePageView(
      controller: pageController,
      children: List.generate(
        
        3,
        (index) => Padding(
          padding: const EdgeInsets.only(right: 16),
          child: const MyRealCard(),
        ),
      ),
    );
  }
}
