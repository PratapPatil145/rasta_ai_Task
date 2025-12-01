
import 'package:flutter/material.dart';

import '../utility/constant_color.dart';

class CommonText extends StatelessWidget {
  final String? text;
  final Color? color;
  final TextAlign? textAlign;
  final double? fontSize;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextDecoration? textDecoration;
  final TextOverflow? overflow;

  const CommonText(
      {super.key, this.text,
        this.maxLines,
        this.color,
        this.fontSize,
        this.fontWeight,
        this.textAlign,
        this.textDecoration,
        this.overflow});

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? "",
      maxLines: maxLines,
      style: TextStyle(
          color: color ?? ConstantColors.textColordarkNew,
          fontFamily: "DMSans",
          decoration: textDecoration ?? TextDecoration.none,
          fontSize: fontSize ?? 14,
          fontWeight: fontWeight ?? FontWeight.normal,
          overflow: overflow),
      textAlign: textAlign ?? TextAlign.start,
    );
  }
}
