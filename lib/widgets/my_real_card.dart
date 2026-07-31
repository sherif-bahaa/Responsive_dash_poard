import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';

class MyRealCard extends StatelessWidget {
  const MyRealCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Align(
          alignment: AlignmentGeometry.centerLeft,
          child: Text(
            "My Card",
            style: HelperRes.styleSemiBold18(
              context,
            ).copyWith(color: Color(0xFF064061)),
          ),
        ),
        SizedBox(height: 8),
        AspectRatio(
          aspectRatio: 415 / 215,
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/Mask group.png"),
              ),
              color: Color(0xFF4EB7F2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 40, top: 30),
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: AlignmentGeometry.centerLeft,
                            child: Text(
                              "Name card",
                              style: HelperRes.styleRegular16(
                                context,
                              ).copyWith(color: Colors.white),
                            ),
                          ),
                          Text(
                            "sherif bahaa",
                            style: HelperRes.styleMedium20(
                              context,
                            ).copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                      Spacer(),
                      Icon(Icons.image_outlined),
                      SizedBox(width: 40),
                    ],
                  ),
                ),
                Expanded(child: SizedBox()),
                Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Text(
                      "0918 8124 0042 8129",
                      style: HelperRes.styleSemiBold24(
                        context,
                      ).copyWith(color: Colors.white),
                    ),
                  ),
                ),
                Flexible(child: SizedBox(height: 16)),
                Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Text(
                      "12/20 - 124",
                      style: HelperRes.styleRegular16(
                        context,
                      ).copyWith(color: Colors.white),
                    ),
                  ),
                ),
               
              ],
            ),
          ),
        ),
      ],
    );
  }
}
