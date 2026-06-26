import 'package:flutter/material.dart';

class CategoryStyle extends StatelessWidget {
  const CategoryStyle({
    super.key,
    required this.nameCategory,
    required this.iconCategory,
    required this.onPressedCategory,
  });
  final String? nameCategory;
  final IconData? iconCategory;
  final VoidCallback? onPressedCategory;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 236, 234, 234),
            borderRadius: BorderRadius.circular(50),
          ),
          child: TextButton(
            onPressed: onPressedCategory,
            child: Icon(iconCategory, size: 30, color: Colors.black),
          ),
        ),
        SizedBox(height: 10),
        Text(
          nameCategory!,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
