import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class InvoicItemCard extends StatelessWidget {
  const InvoicItemCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });
  final String image, title, subtitle;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue,
        child: SvgPicture.asset(image),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}
