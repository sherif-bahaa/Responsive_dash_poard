import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restext/core/App_assets.dart';
import 'package:restext/core/helper_res.dart';
import 'package:restext/models/drawer_item_model.dart';
import 'package:restext/widgets/drawer_item.dart';
import 'package:restext/widgets/user_info_list_tile.dart';

class CustomeDrawer extends StatefulWidget {
  const CustomeDrawer({super.key});
  static const List<DrawerItemModel> drawerItems = [
    DrawerItemModel(title: 'Dashboard', image: Assets.imagesDashpoard),
    DrawerItemModel(title: 'My Transactions', image: Assets.imagesConvertCard),
    DrawerItemModel(title: 'Statistics', image: Assets.imagesStatics),
    DrawerItemModel(title: 'Wallet Account', image: Assets.imagesWallet),
    DrawerItemModel(title: 'My Investments', image: Assets.imagesInvestments),
  ];

  @override
  State<CustomeDrawer> createState() => _CustomeDrawerState();
}

class _CustomeDrawerState extends State<CustomeDrawer> {
  int activeItem = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      color: Colors.white,
      child: Center(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(left: 0.0),
                
                child: UserInfoListTile(
                  image: Assets.imagesFrame,
                  title: 'Sherif Bahaa',
                  subtitle: 'sherif.bahaa@example.com',
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverList.builder(
              itemCount: CustomeDrawer.drawerItems.length,
              itemBuilder: ((context, index) {
                return GestureDetector(
                  onTap: () {
                    if (activeItem != index) {
                      setState(() {
                        activeItem = index;
                      });
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: DrawerItem(
                      drawerItemModel: CustomeDrawer.drawerItems[index],
                      isSelected: activeItem == index,
                    ),
                  ),
                );
              }),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                children: [
                  Expanded(child: SizedBox(height: 10)),
                  ListTile(
                    leading: SvgPicture.asset(Assets.imagesSetting),
                    title: Text(
                      'Settings',
                      style: HelperRes.styleMedium16(context),
                    ),
                  ),

                  SizedBox(height: 10),
                  ListTile(
                    leading: SvgPicture.asset(Assets.imagesLogout),
                    title: Text(
                      'Logout',
                      style: HelperRes.styleMedium16(context),
                    ),
                  ),
                  SizedBox(height: 46),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
