import 'package:flutter/material.dart';
import 'package:flutter_work_test/theme/shared/app_colors.dart';
import 'package:flutter_work_test/theme/shared/dimensions.dart';

class InactiveButton extends StatelessWidget {
  final String label;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const InactiveButton({
    super.key,
    required this.label,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.secondaryWhite,
          borderRadius: borderRadius ?? BorderRadius.circular(Dimensions.medium),
          border: Border.all(color: AppColors.primaryDarkBlue, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.medium,
            vertical: Dimensions.small,
          ),
          child: Center(
            child: Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppColors.primaryDarkBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
