import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';
import 'package:restext/widgets/custome_text_faild.dart';

class TitleTextField extends StatelessWidget {
  const TitleTextField({
    super.key,
    required this.title,
    required this.hintText,
  });
  final String title;
  final String hintText;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: HelperRes.styleSemiBold16(context)),
          CustomeTextFaild(hintText: hintText),
        ],
      ),
    );
  }
}
