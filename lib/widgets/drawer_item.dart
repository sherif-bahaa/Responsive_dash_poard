import 'package:flutter/material.dart';

import 'package:restext/models/drawer_item_model.dart';
import 'package:restext/widgets/active_and_in_active_list_tile.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    super.key,
    required this.drawerItemModel,
    required this.isSelected,
  });
  final DrawerItemModel drawerItemModel;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return isSelected
        ? ActiveListTile(drawerItemModel: drawerItemModel)
        : InActiveListTile(drawerItemModel: drawerItemModel);
  }
}

