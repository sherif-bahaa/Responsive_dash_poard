import 'package:flutter/material.dart';
import 'package:restext/views/dashpoard_descktop_layout.dart';
import 'package:restext/views/dashpoard_mobile_layout.dart';
import 'package:restext/views/dashpoard_tablet_layout.dart';
import 'package:restext/widgets/adabtive_layout.dart';

class DashpoardView extends StatelessWidget {
  const DashpoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      // appBar: AppBar(title: const Text('Dashboard View')),
      body: AdabtiveLayout(
        mobilelayout: (context) => const DashpoardMobileLayout(),
        tabletlayout: (context) => const DashpoardTabletLayout(),
        desktoplayout: (context) => const DashpoardDescktopLayout(),
      ),
    );
  }
}
