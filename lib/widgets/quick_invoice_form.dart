import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';
import 'package:restext/widgets/title_text_field.dart';

class QuickInvoiceForm extends StatelessWidget {
  const QuickInvoiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: const TitleTextField(
                title: "Customer name",
                hintText: "Type customer name",
              ),
            ),
            Expanded(
              child: const TitleTextField(
                title: "Customer email",
                hintText: "Type customer email",
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: const TitleTextField(
                title: "Item name",
                hintText: "Type customer name",
              ),
            ),
            Expanded(
              child: const TitleTextField(title: "Item mount", hintText: "USD"),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child:  Text(
                    "Add More Details",
                    style: HelperRes.styleBold16(context),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color(0xFF4EB7F2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      "Send Mony",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
