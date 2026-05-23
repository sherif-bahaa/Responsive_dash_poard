import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';

class DashpoardView extends StatelessWidget {
  const DashpoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard View')),
      body: Center(
        child: Text(
          'Welcome to the Dashboard View!',
          style: TextStyle(fontSize: HelperRes.getresponsivefont(context, size: 24)),
        ),
      ),
    );
  }
}

