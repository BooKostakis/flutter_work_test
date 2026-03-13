import 'package:flutter/material.dart';
import 'package:flutter_work_test/theme/shared/app_colors.dart';
import 'package:flutter_work_test/theme/shared/dimensions.dart';

class OrderErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const OrderErrorWidget({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, color: AppColors.secondaryRed, size: Dimensions.xxLarge),
        const SizedBox(height: Dimensions.medium),
        Text(
          message,
          style: const TextStyle(color: AppColors.primaryRed, fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
