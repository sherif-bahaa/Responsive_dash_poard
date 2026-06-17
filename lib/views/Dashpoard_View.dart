import 'package:flutter/material.dart';
import 'package:restext/views/dashpoard_descktop_layout.dart';
import 'package:restext/widgets/adabtive_layout.dart';
import 'package:restext/widgets/custome_drawer.dart';

class DashpoardView extends StatelessWidget {
  const DashpoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      // appBar: AppBar(title: const Text('Dashboard View')),
      body: AdabtiveLayout(
        mobilelayout: (context) => SizedBox(),
        tabletlayout: (context) => const CustomeDrawer(),
        desktoplayout: (context) => const DashpoardDescktopLayout(),
      ),
    );
  }
}
