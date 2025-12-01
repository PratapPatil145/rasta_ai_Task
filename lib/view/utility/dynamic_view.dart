
import 'package:flutter/material.dart';

import '../components/common_text.dart';
import 'Utils.dart';
import 'constant_color.dart';

class DynamicView {
  static BuildContext? loadingContext;
  static bool isDismissCalled = false;
  static showProgress(String msg, context) {
    isDismissCalled = false;
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: ((BuildContext loadingContext1) {
        loadingContext = loadingContext1;
        if (isDismissCalled) dismissProgress();
        return Dialog(
          child: Container(
            height: Utils.getSize(65),
            decoration: new BoxDecoration(
              shape: BoxShape.rectangle,
              color: const Color(0xFFFFFF),
              // borderRadius: new BorderRadius.all(new Radius.circular(32.0)),
            ),
            padding:
                // EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
                EdgeInsets.all(16.0),
            child: Center(
              child: new Row(
                children: [
                  Expanded(
                    child: CommonText(
                      text: msg,
                      color: ConstantColors.textColorDark,
                    ),
                  ),
                  SizedBox(width: Utils.getSize(16)),
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ConstantColors.color2,
                    ),
                    strokeWidth: 4.0,
                  ),
                  SizedBox(width: Utils.getSize(16)),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  static dismissProgress() {
    try {
      isDismissCalled = true;
      if (loadingContext != null) Navigator.pop(loadingContext!);
      loadingContext = null;
    } catch (e) {
      Utils.showLog("log", "Error::" + e.toString());
    }
  }
}
