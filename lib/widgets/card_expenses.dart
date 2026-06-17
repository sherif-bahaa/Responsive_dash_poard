import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class CardExpenses extends StatelessWidget {
  const CardExpenses({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 180,
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromARGB(255, 208, 208, 208)),
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.grey[50],
              child: SvgPicture.asset(
                image,
                width: 24,
                height: 24,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 20,
              color: Color.fromARGB(255, 113, 113, 113),
            ),
          ),
        ],
      ),
    );
  }
}
