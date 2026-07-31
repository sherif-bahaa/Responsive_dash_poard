import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restext/core/helper_res.dart';
import 'package:restext/models/drawer_item_model.dart';

class InActiveListTile extends StatelessWidget {
  const InActiveListTile({super.key, required this.drawerItemModel});

  final DrawerItemModel drawerItemModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemModel.image),
      title: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(
          drawerItemModel.title,
          style: HelperRes.styleMedium16(context),
        ),
      ),
    );
  }
}

class ActiveListTile extends StatelessWidget {
  const ActiveListTile({super.key, required this.drawerItemModel});

  final DrawerItemModel drawerItemModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemModel.image),
      title: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(
          drawerItemModel.title,
          style: HelperRes.styleBold16(context),
        ),
      ),
      trailing: Container(
        width: 5,

        decoration: BoxDecoration(
          color: const Color(0xFF4EB7F2),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
