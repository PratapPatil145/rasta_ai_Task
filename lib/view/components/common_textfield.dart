import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utility/constant_color.dart';
import 'common_text.dart';

class CommonTextField extends StatelessWidget {
  final String? hintText;
  final double? fontTextSize;
  final String? headerLabel;
  final EdgeInsetsGeometry? contentPadding;
  final Color? hintTextColor;
  final FontWeight? hintTextFontWeight;
  final double? hintTextFontSize;
  final String? Function(String?)? validator;
  final Color? fillColor;
  final Color? borderColor;
  final TextInputType? keyBoardType;
  final TextEditingController? con;
  final bool? readOnly;
  final void Function()? onTap;
  final Widget? prefix;
  final Widget? suffix;
  final int? maxLine;
  final List<TextInputFormatter>? inputFormatters;
  final bool? obscureText;
  final bool? borderOutline;
  final bool? isDense;
  final Function()? onEditingComplete;
  final Function(String)? onChanged;
  final bool? isValidate;
  final int? maxLength;
  final String? suffixPath;
  final Icon? suffixIcon;
  final Color? suffixColor;
  final double? suffixImageSize;
  final void Function()? onSuffixTap;

  const CommonTextField({
    super.key,
    this.hintText,
    this.fontTextSize,
    this.headerLabel,
    this.contentPadding,
    this.hintTextColor,
    this.hintTextFontWeight,
    this.hintTextFontSize,
    this.fillColor,
    this.borderColor,
    this.keyBoardType,
    this.con,
    this.validator,
    this.readOnly,
    this.onTap,
    this.prefix,
    this.suffix,
    this.inputFormatters,
    this.maxLine,
    this.obscureText,
    this.borderOutline,
    this.isDense,
    this.onEditingComplete,
    this.onChanged,
    this.isValidate,
    this.maxLength,
    this.suffixPath,
    this.suffixIcon,
    this.suffixColor,
    this.suffixImageSize,
    this.onSuffixTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            headerLabel != null
                ? Flexible(
                    child: CommonText(text: headerLabel, color: ConstantColors.textColordarkNew),
                  )
                : SizedBox(),
            SizedBox(width: 2),
            isValidate ?? true ? CommonText(text: "*", color: Colors.red) : SizedBox(),
          ],
        ),
        SizedBox(height: 4),
        TextFormField(
          style: TextStyle(fontSize: 14),
          maxLines: maxLine ?? 1,
          controller: con,
          maxLength: maxLength,
          keyboardType: keyBoardType,
          validator: validator,
          readOnly: readOnly ?? false,
          onTap: onTap,
          enabled: true,
          obscureText: obscureText ?? false,
          inputFormatters: inputFormatters,
          cursorColor: ConstantColors.primaryColor,
          onEditingComplete: onEditingComplete,
          onChanged: onChanged,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            errorStyle: TextStyle(color: Colors.red.shade900),
            filled: true,
            isDense: isDense ?? true,
            hintText: hintText ?? 'Please type here..',
            contentPadding:
                contentPadding ??
                EdgeInsets.symmetric(
                  horizontal: (((((MediaQuery.of(context).size.width) / 360) * 100) * 10) / 100),
                  vertical: (((((MediaQuery.of(context).size.width) / 360) * 100) * 12) / 100),
                ),
            prefixIcon: prefix,
            suffixIcon: suffixPath != "" && suffixPath != null
                ? suffixPath?.toLowerCase().contains(".svg") ?? false
                      ? UnconstrainedBox(
                          child: GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: onSuffixTap,
                            child: Container(
                              padding: EdgeInsets.all(4),
                              child: IgnorePointer(
                                child: SvgPicture.asset(
                                  suffixPath ?? "",
                                  height: suffixImageSize ?? 14,
                                  width: suffixImageSize ?? 14,
                                ),
                              ),
                            ),
                          ),
                        )
                      : GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: onSuffixTap,
                          child: Container(
                            padding: EdgeInsets.fromLTRB(10.0, 12.0, 10.0, 12.0),
                            child: Image.asset(
                              suffixPath ?? "",
                              height: suffixImageSize ?? 14,
                              width: suffixImageSize ?? 14,
                              color: suffixColor ?? ConstantColors.black,
                            ),
                          ),
                        )
                : suffixIcon ?? suffix,
            hintStyle: TextStyle(fontSize: hintTextFontSize ?? 14),
            fillColor: fillColor ?? ConstantColors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular((((((MediaQuery.of(context).size.width) / 360) * 100) * 6) / 100)),
              borderSide: const BorderSide(
                width: 0.5,
                style: BorderStyle.solid,
                color: ConstantColors.lightGreyBorderColor,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular((((((MediaQuery.of(context).size.width) / 360) * 100) * 6) / 100)),
              borderSide: const BorderSide(width: 0.5, style: BorderStyle.solid, color: Colors.red),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular((((((MediaQuery.of(context).size.width) / 360) * 100) * 6) / 100)),
              borderSide: const BorderSide(
                width: 0.5,
                style: BorderStyle.solid,
                color: ConstantColors.lightGreyBorderColor,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular((((((MediaQuery.of(context).size.width) / 360) * 100) * 6) / 100)),
              borderSide: const BorderSide(width: 0.5, style: BorderStyle.solid, color: ConstantColors.red),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular((((((MediaQuery.of(context).size.width) / 360) * 100) * 6) / 100)),
              borderSide: const BorderSide(
                width: 0.5,
                style: BorderStyle.solid,
                color: ConstantColors.lightGreyBorderColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
