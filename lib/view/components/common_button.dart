import 'package:flutter/material.dart';

import '../utility/constant_color.dart';
import '../utility/indicator.dart';
import 'common_text.dart';


class CommonButton extends StatelessWidget {
  final String? label;
  final Color? buttonColor;
  final double? height;
  final void Function()? onPressed;
  final double? labelSize;
  final Color? labelColor;
  final FontWeight? labelWeight;
  final double? buttonRadius;
  final String? labelLogo;
  final Color? buttonBorderColor;
  final bool? load;
  final double? width;
  final Color? buttonColorGrade;

  const CommonButton({
    super.key,
    this.label,
    this.buttonColor,
    this.height,
    this.width,
    this.onPressed,
    this.labelSize,
    this.labelColor,
    this.labelWeight,
    this.buttonRadius,
    this.labelLogo,
    this.buttonBorderColor,
    this.load,
    this.buttonColorGrade,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateColor.resolveWith((states) => buttonColor ?? ConstantColors.primaryColor),
          shape: WidgetStateProperty.resolveWith(
            (states) => RoundedRectangleBorder(
              side: BorderSide(color: buttonBorderColor ?? ConstantColors.primaryColor),
              borderRadius: BorderRadius.all(Radius.circular(buttonRadius ?? 10)),
            ),
          ),
          padding: WidgetStateProperty.resolveWith((states) => EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
          elevation: WidgetStateProperty.resolveWith((states) => 0.0),
        ),
        child: load ?? false
            ? ProgressView()
            : CommonText(
                text: label ?? "",
                fontSize: labelSize ?? 16,
                color: labelColor ?? ConstantColors.white,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
      ),
    );
  }
}
