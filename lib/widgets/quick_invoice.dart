import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';
import 'package:restext/widgets/invoice_header.dart';
import 'package:restext/widgets/invoice_list_view.dart';
import 'package:restext/widgets/quick_invoice_form.dart';

class QuickInvoice extends StatelessWidget {
  const QuickInvoice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // border: Border.all(color: const Color.fromARGB(255, 208, 208, 208)),
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(
        children: [
          const InvoiceHeader(),
          const LatestTransaction(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: const InvoiceListView(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: const Divider(
              color: Color.fromARGB(255, 208, 208, 208),
              height: 24,
            ),
          ),
          const QuickInvoiceForm(),

          // const Divider(color: Color.fromARGB(255, 208, 208, 208), height: 1),
        ],
      ),
    );
  }
}

class LatestTransaction extends StatelessWidget {
  const LatestTransaction({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Text(
          textAlign: TextAlign.left,
          "Latest Transactions",
          style: HelperRes.styleSemiBold16(context).copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
