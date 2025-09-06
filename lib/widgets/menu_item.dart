// lib/widgets/menu_item.dart
import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final String title;
  final String iconPath;
  final double size;

  const MenuItem({
    super.key,
    required this.title,
    required this.iconPath,
    this.size = 70,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: size,
          width: size,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 6,
                offset: const Offset(2, 2),
              ),
            ],
          ),
          child: Center(
            child: Image.asset(iconPath, height: size * 0.4),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 12, fontFamily: "Poppins"),
        ),
      ],
    );
  }
}
