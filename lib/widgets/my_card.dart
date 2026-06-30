import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restext/core/App_assets.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("My Card"),
        Container(
          decoration: BoxDecoration(
            color: Color(0xFF4EB7F2),

            borderRadius: BorderRadius.circular(16),
          ),

          child: SvgPicture.asset(Assets.imagesMaskgroup),
        ),
      ],
    );
  }
}
