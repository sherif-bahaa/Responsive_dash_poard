import 'package:flutter/material.dart';
import 'package:restext/core/App_assets.dart';
import 'package:restext/models/invoice_model.dart';
import 'package:restext/widgets/invoic_item_card.dart';

class InvoiceListView extends StatelessWidget {
  const InvoiceListView({super.key});
  static const List<InvoiceModel> invoiceItems = [
    InvoiceModel(
      image: Assets.imagesFrame1,
      title: 'Madrani Andi',
      subtitle: 'Madraniadi20@gmail.com',
    ),
    InvoiceModel(
      image: Assets.imagesFrame2,
      title: 'Josua Nunito',
      subtitle: 'josua.nunito@example.com',
    ),
    InvoiceModel(
      image: Assets.imagesFrame,
      title: 'sherif bahaa',
      subtitle: 'sherif.bahaa@example.com',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: invoiceItems.length,
        itemBuilder: (context, index) {
          final item = invoiceItems[index];
          return Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 237, 237, 237),
              borderRadius: BorderRadius.circular(8.0),
            ),
            margin: const EdgeInsets.all(8.0),
            padding: const EdgeInsets.all(8.0),
            //color: const Color.fromARGB(255, 237, 237, 237),
            child: IntrinsicWidth(
              child: InvoicItemCard(
                image: item.image,
                title: item.title,
                subtitle: item.subtitle,
              ),
            ),
          );
        },
      ),
    );
  }
}
