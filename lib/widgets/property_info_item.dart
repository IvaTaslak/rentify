import 'package:flutter/material.dart';
import 'package:rentify/utils/app_colors.dart';

class PropertyInfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const PropertyInfoItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 19, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
