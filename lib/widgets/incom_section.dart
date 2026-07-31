import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';
import 'package:restext/widgets/detailed_incom_chart.dart';
import 'package:restext/widgets/income_cart.dart';

class IncomSection extends StatelessWidget {
  const IncomSection({super.key});

  @override
  Widget build(BuildContext context) {
    log(MediaQuery.of(context).size.width.toString());
    double width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: const IncomHeader(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child:
                  (width > 900 && width < 1385) ||
                      ((width > 600 && width < 900) && width < 702) ||
                      width < 600
                  ? Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: const DetailedIncomChart(),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        AspectRatio(
                          aspectRatio: 1,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 8.0,
                              bottom: 8.0,
                              top: 8.0,
                            ),
                            child: const IncomeCart(),
                          ),
                        ),
                        Expanded(child: IncomSectionDetails()),
                      ],
                    ),
            ),
            // Add income content here
          ],
        ),
      ),
    );
  }
}

class IncomSectionDetails extends StatelessWidget {
  const IncomSectionDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16, left: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(radius: 8, backgroundColor: Color(0xFF208CC8)),
              SizedBox(width: 16),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.fill,

                  child: Text(
                    "Design service",
                    maxLines: 2,
                    style: HelperRes.styleMedium16(
                      context,
                    ).copyWith(color: Color(0XFF064061)),
                  ),
                ),
              ),
              //const Spacer(flex: 2),
              Expanded(child: SizedBox()),
              Text(
                "40 %",
                style: HelperRes.styleRegular16(
                  context,
                ).copyWith(color: Color(0XFF208CC8)),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(radius: 8, backgroundColor: Color(0xFF4EB7F2)),
              SizedBox(width: 16),
              Text(
                "Design product",
                style: HelperRes.styleRegular16(
                  context,
                ).copyWith(color: Color(0XFF064061)),
              ),
              Expanded(child: SizedBox()),
              Text(
                "25 %",
                style: HelperRes.styleMedium16(
                  context,
                ).copyWith(color: Color(0XFF208CC8)),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(radius: 8, backgroundColor: Color(0xFF064061)),
              SizedBox(width: 16),
              Text(
                "Product royalti",
                style: HelperRes.styleRegular16(
                  context,
                ).copyWith(color: Color(0XFF064061)),
              ),
              Expanded(child: SizedBox()),
              Text(
                "22 %",
                style: HelperRes.styleMedium16(
                  context,
                ).copyWith(color: Color(0XFF208CC8)),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(radius: 8, backgroundColor: Color(0xFFE2DECD)),
              SizedBox(width: 16),
              Text(
                "Other",
                style: HelperRes.styleRegular16(
                  context,
                ).copyWith(color: Color(0XFF064061)),
              ),
              Expanded(child: SizedBox()),
              Text(
                "20 %",
                style: HelperRes.styleMedium16(
                  context,
                ).copyWith(color: Color(0XFF208CC8)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class IncomHeader extends StatelessWidget {
  const IncomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Income', style: HelperRes.styleSemiBold16(context)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 208, 208, 208)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Text(
                'Monthly',
                style: HelperRes.styleMedium20(
                  context,
                ).copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.keyboard_arrow_down,
                size: 24,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
