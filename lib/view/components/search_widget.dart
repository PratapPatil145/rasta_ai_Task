import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utility/Utils.dart';
import '../utility/constant_color.dart';

class SearchBoxWidget extends StatelessWidget {
  SearchBoxWidget({
    super.key,
    required this.searchController,
    required this.onChanged,
    this.onFilter,
    this.onQRScan,
    required this.filterColor,
    this.fillColor,
    this.suffix,
    this.isFilterShow,
    this.noPadding,
    this.hintText,
    this.count,
  });

  final TextEditingController searchController;

  final Function(String) onChanged;

  final void Function()? onFilter;

  final void Function()? onQRScan;

  final Color? filterColor;
  final Color? fillColor;
  final String? hintText;

  final Widget? suffix;

  bool? isFilterShow = false;
  bool? noPadding = false;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Utils.getSize(45),
      margin: noPadding ?? false
          ? EdgeInsets.symmetric(horizontal: Utils.getSize(0.0), vertical: 0)
          : EdgeInsets.symmetric(horizontal: Utils.getSize(24.0), vertical: 0),
      child: Row(
        children: <Widget>[
          Flexible(
            child: CupertinoTextField(
              placeholder: hintText ?? "",

              placeholderStyle: TextStyle(
                color: ConstantColors.grey,
                fontSize: Utils.getSize(16),
                fontWeight: FontWeight.w400,
                fontFamily: FontFamily.selectedFont,
              ),
              decoration: BoxDecoration(
                color: fillColor ?? Colors.white,
                border: Border.all(color: ConstantColors.white),
                borderRadius: BorderRadius.all(Radius.circular(Utils.getSize(12))),
              ),
              controller: searchController,
              // style: DynamicViews.textStyle,
              onChanged: onChanged,
              prefix: Container(
                margin: EdgeInsets.only(left: Utils.getSize(8)),
                child: Icon(Icons.search, color: Colors.black),
              ),
              suffix: Container(
                margin: EdgeInsets.only(right: Utils.getSize(8)),
                child: suffix,
              ),
            ),
          ),
          Visibility(
            visible: isFilterShow ?? false,
            child: SizedBox(width: Utils.getSize(10)),
          ),
        ],
      ),
    );
  }
}
