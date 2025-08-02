import 'package:flutter/material.dart';
import 'package:dextrologix_demo/app/app_constant/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.color,
    required this.text,
    this.onPressed,
    this.width,
    this.height = 55.0,
    this.border = 10,
    this.horizontalPadding,
    this.horizntalMargin = 0.0,
    this.verticalMargin = 0.0,
    this.borderColor = Colors.transparent,
    this.verticalPadding,
    this.hasShadow = true, // added parameter
  }) : super(key: key);

  final Color color;
  final Color borderColor;
  final double? width;
  final double height;
  final Widget text;
  final double? horizontalPadding;
  final double? verticalPadding;
  final double border;
  final double horizntalMargin;
  final double verticalMargin;
  final VoidCallback? onPressed;
  final bool hasShadow; // added field

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(border),
          border: Border.all(color: borderColor),
          boxShadow: hasShadow
              ? [
                  BoxShadow(
                    color: AppColors.kPrimary.withOpacity(0.4),
                    blurRadius: 15.5,
                    spreadRadius: 0,
                    offset: Offset(0, 12),
                  ),
                ]
              : [],
        ),
        margin: EdgeInsets.symmetric(
            horizontal: horizntalMargin, vertical: verticalMargin),
        width: width ?? double.infinity,
        height: height,
        child: Center(child: text),
      ),
    );
  }
}
