import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';

class TransactionHistory extends StatelessWidget {
  TransactionHistory({super.key});
  final List cardInfoList = const [
    CustomListTile(
      text: "Cash Withdrawal",
      subtitle: "13 Apr, 2022 ",
      price: "20,129",
      index: 0,
    ),

    CustomListTile(
      text: "Landing Page project",
      subtitle: "13 Apr, 2022 at 3:30 PM",
      price: "2000",
      index: 1,
    ),

    CustomListTile(
      text: "Juni Mobile App project",
      subtitle: "13 Apr, 2022 at 3:30 PM",
      price: "20,129",
      index: 2,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4.0),
          child: ListTile(
            visualDensity: const VisualDensity(vertical: -4, horizontal: 0),
            dense: true,

            minTileHeight: 0,
            title: Text(
              'Transaction History',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              'See All',
              style: TextStyle(fontSize: 16, color: Colors.blue),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Text(
            "13 April 2022",
            style: HelperRes.styleRegular16(context).copyWith(color: Color(0xFFAAAAAA)),
          ),
        ),
        const SizedBox(height: 8),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3, // Replace with your actual transaction count
          itemBuilder: (context, index) {
            return cardInfoList[index % cardInfoList.length];
          },
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.text,
    required this.subtitle,
    required this.price,
    required this.index,
  });
  final String text;
  final String subtitle;
  final String price;
  final int index; // Replace with your actual index value

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Color(0xFFFAFAFA),
      ),
      child: ListTile(
        title: Text(
          text,
          style: HelperRes.styleSemiBold16(context).copyWith(color: Color(0xFF064061)),
        ),
        subtitle: Text(
          subtitle,
          style: HelperRes.styleRegular16(context).copyWith(color: Color(0xFFAAAAAA)),
        ),
        trailing: Text(
          '\$${price}',
          style: HelperRes.styleSemiBold20(context).copyWith(
            color: index == 0 ? Colors.red : Colors.green,
          ),
        ),
      ),
    );
  }
}
