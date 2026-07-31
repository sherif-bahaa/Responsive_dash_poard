
import 'package:flutter/material.dart';
import 'package:restext/core/helper_res.dart';

class InvoiceHeader extends StatelessWidget {
  const InvoiceHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        'Quick Invoice',
        style: HelperRes.styleBold16(context).copyWith(color: Colors.black),
      ),
      trailing: CircleAvatar(
        backgroundColor: const Color.fromARGB(255, 243, 243, 243),
        child: IconButton(
          icon: const Icon(Icons.add, color: Color(0xFF4EB7F2), size: 16),
          onPressed: () {
            // Handle add button press
          },
        ),
      ),
    );
  }
}
