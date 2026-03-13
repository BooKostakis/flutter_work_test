import 'package:flutter/material.dart';
import 'package:flutter_work_test/theme/shared/dimensions.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final Gradient gradient;
  final VoidCallback? onPressed;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.gradient,
    required this.onPressed,
    this.borderRadius,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: Ink(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: borderRadius ?? BorderRadius.circular(20),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: borderRadius ?? BorderRadius.circular(20),
          child: Padding(
            padding:
                padding ??
                const EdgeInsets.symmetric(
                  horizontal: Dimensions.medium,
                  vertical: Dimensions.small,
                ),
            child: Center(child: Text(label, style: theme.textTheme.labelLarge)),
          ),
        ),
      ),
    );
  }
}
