import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restext/core/helper_res.dart';
import 'package:restext/models/card_expenses_model.dart';

class ActiveCardExpenses extends StatelessWidget {
  const ActiveCardExpenses({super.key, required this.cardInfo});
  final CardExpensesModel cardInfo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color.fromARGB(255, 208, 208, 208)),
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xff4EB7F2),
        ),
        child: Column(
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color.fromARGB(255, 92, 192, 250),
                child: SvgPicture.asset(
                  cardInfo.image,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: Colors.white,
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 34),
                    Text(
                      cardInfo.title,
                      style: HelperRes.styleSemiBold16(context).copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cardInfo.date,
                      style: HelperRes.styleRegular14(context).copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Text(
                        cardInfo.price,
                        style: HelperRes.styleSemiBold20(context).copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InActiveExpensesItem extends StatelessWidget {
  const InActiveExpensesItem({super.key, required this.cardInfo});

  final CardExpensesModel cardInfo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color.fromARGB(255, 208, 208, 208)),
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Column(
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color.fromARGB(255, 243, 242, 242),
                child: SvgPicture.asset(cardInfo.image, width: 24, height: 24),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: Color.fromARGB(255, 113, 113, 113),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 34),
                    Text(cardInfo.title, style: HelperRes.styleSemiBold16(context)),
                    const SizedBox(height: 8),
                    Text(cardInfo.date, style: HelperRes.styleRegular14(context)),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Text(
                        cardInfo.price,
                        style: HelperRes.styleSemiBold20(context).copyWith(
                          color: const Color.fromARGB(255, 93, 177, 237),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
