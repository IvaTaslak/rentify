import 'package:flutter/material.dart';
import 'package:rentify/utils/app_colors.dart';

class PropertyPhoto extends StatelessWidget {
  final String? imagePath;

  const PropertyPhoto({super.key, this.imagePath});

  Widget _placeholder() {
    return const ColoredBox(
      color: AppColors.accent,
      child: Center(
        child: Icon(
          Icons.home_work_outlined,
          size: 64,
          color: AppColors.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.isEmpty) {
      return _placeholder();
    }

    return Image.asset(
      imagePath!,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _placeholder();
      },
    );
  }
}
