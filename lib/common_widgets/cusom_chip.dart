import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String text;
  final bool isSelected;

  const CategoryItem({
    super.key,
    required this.text,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        gradient: isSelected
            ? LinearGradient(
          colors: [
            Color(0xFF61BDFB),
            Color(0xFF3CA7F4),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        )
            : null,
        color: isSelected ? null : Color(0xFFF5F5F7),
        borderRadius: BorderRadius.circular(20),
        boxShadow: isSelected
            ? [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ]
            : [],
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[600],
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
