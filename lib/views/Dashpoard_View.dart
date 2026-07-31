import 'package:flutter/material.dart';
import 'package:restext/views/dashpoard_descktop_layout.dart';
import 'package:restext/views/dashpoard_mobile_layout.dart';
import 'package:restext/views/dashpoard_tablet_layout.dart';
import 'package:restext/widgets/adabtive_layout.dart';
import 'package:restext/widgets/custome_drawer.dart';

class DashpoardView extends StatelessWidget {
  const DashpoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MediaQuery.of(context).size.width < 600
          ? AppBar(
              elevation: 0,
              backgroundColor: Color(0xFF4EB7F2),
              leading: Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
            )
          : null,
      drawer: const CustomeDrawer(),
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
