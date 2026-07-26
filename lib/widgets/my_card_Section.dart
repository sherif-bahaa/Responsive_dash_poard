import 'package:flutter/material.dart';
import 'package:restext/widgets/List_Dote_Indecator.dart';
import 'package:restext/widgets/my_cards_page_view.dart';


class MyCardSection extends StatefulWidget {
  const MyCardSection({super.key});

  @override
  State<MyCardSection> createState() => _MyCardSectionState();
}

class _MyCardSectionState extends State<MyCardSection> {
  late PageController _pageController;
  int _currentPage = 0;
  initState() {
    _pageController = PageController();
    _pageController.addListener(() {
      _currentPage = _pageController.page!.round();
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          MyCardsPageView(pageController: _pageController),
          SizedBox(height: 20),
          ListDoteIndecator(currentPage: _currentPage),
          SizedBox(height: 8),
          Divider(color: Color.fromARGB(255, 236, 235, 235), thickness: 1),
        ],
      ),
    );
  }
}
