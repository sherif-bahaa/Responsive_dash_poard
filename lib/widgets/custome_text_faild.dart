import 'package:flutter/material.dart';

class CustomeTextFaild extends StatelessWidget {
  const CustomeTextFaild({super.key, required this.hintText});

  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        fillColor: Color(0xFFFAFAFA),
        filled: true,
        hintText: hintText,
        // prefixIcon: const Icon(Icons.search),
        border: builedOutlineInputBorder(),
        enabledBorder: builedOutlineInputBorder(),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(
            color: Color.fromARGB(255, 174, 174, 174),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder builedOutlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(color: Color(0xFFFAFAFA)),
    );
  }
}
