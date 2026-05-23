import 'package:flutter/material.dart';
import 'package:restext/widgets/adabtive_layout.dart';

class DashpoardView extends StatelessWidget {
  const DashpoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard View')),
      body: AdabtiveLayout(mobilelayout: (context)=>SizedBox(), tabletlayout: (context)=>SizedBox(), desktoplayout: (context)=>SizedBox())
    );
  }
}

