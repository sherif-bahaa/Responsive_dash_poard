import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restext/core/helper_res.dart';

class UserInfoListTile extends StatelessWidget {
  //const UserInfoListTile({super.key});
  final String image, title, subtitle;
  const UserInfoListTile({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30.0),
      child: Card(
        color: Color(0xFFFAFAFA),
        elevation: 0,
        child: ListTile(
          leading: SvgPicture.asset(image),
          title: FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: Text(title, style: HelperRes.styleSemiBold16(context)),
          ),
          subtitle: FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: Text(subtitle, style: HelperRes.styleRegular14(context)),
          ),
        ),
      ),
    );
  }
}
