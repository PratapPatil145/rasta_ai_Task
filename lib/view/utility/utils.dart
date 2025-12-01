import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:intl/intl.dart';

class Utils {
  static String dateFormat = "dd/MM/yyyy";
  static String sqlDateFormat = "yyyy-MM-dd HH:mm:ss";
  static String emailDateFormat = "yyyyMMddHHmmss";
  static String sqlDateFormatWithT = "yyyy-MM-ddTHH:mm:ss";
  static String serverDateFormat = "yyyy-MM-dd";
  static String previewDateFormat = "EEEE, dd MMM, yyyy\u2022HH:mm";
  static String serverDateFormatNew = "yyyy-MM-ddTHH:mm:ssZ";
  static String displayDate = "hh:mm aaa";
  static String time = "hh:mm aaa";
  static String sessionDateWithTime = "dd-MM-yyyy h:mm a";
  static String serverFormat = "dd MMM yyyy";

  static getSize(double size) {
    return size;
  }

  static String getDayWithSuffix(int day) {
    if (day >= 11 && day <= 13) return '${day}th';
    switch (day % 10) {
      case 1:
        return '${day}st';
      case 2:
        return '${day}nd';
      case 3:
        return '${day}rd';
      default:
        return '${day}th';
    }
  }

  static String formatDateNew(DateTime date) {
    final dayWithSuffix = getDayWithSuffix(date.day);
    final month = DateFormat('MMM').format(date);
    final year = DateFormat('y').format(date);
    return '$dayWithSuffix $month, $year';
  }

  static showLog(tag, text) {
    if (!kReleaseMode) {
      try {
        final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk

        pattern.allMatches(tag + " : \n" + text).forEach((match) => print(match.group(0)));
      } catch (e) {
        Utils.showLog("log", e.toString());
      }
    }
  }

  static bool checkStringWithZero(String check) {
    if (check == "" ||
        check.isEmpty ||
        check == "null" ||
        check == "0" ||
        check == "0.0" ||
        check == "0.00" ||
        check == "00.00" ||
        check == "0.000" ||
        check == "0.0000" ||
        check == "NULL") {
      return true;
    } else {
      return false;
    }
  }

  static String getZeroIfNull(String check) {
    if (check == "" || check.isEmpty || check == "null" || check == "NULL" || check == "0") {
      return "0";
    } else {
      return check;
    }
  }



  static double getZeroIfNullMap(String check) {
    if (check == "" || check.isEmpty || check == "null" || check == "NULL" || check == "0" || check == "string") {
      return 0;
    } else {
      return double.parse(check);
    }
  }

  static bool checkIfDoubleForMap(String check) {
    if (check == "" || check.isEmpty || check == "null" || check == "NULL" || check == "0" || check == "string") {
      return false;
    } else {
      return true;
    }
  }

  static String getBlankIfNull(String check, {String? pre, String? post, String? placeHolder, bool? withZero}) {
    if (check == "" ||
        check.isEmpty ||
        check == "null" ||
        check == "NULL" ||
        ((withZero ?? false) && (check == "0" || check == "0.0"))) {
      return placeHolder ?? "";
    } else {
      return (pre ?? "") + check + (post ?? "");
    }
  }

  static bool checkString(String check, {String? also, String? also2}) {
    if (check == "" ||
        check.isEmpty ||
        check == "null" ||
        check == "NULL" ||
        check == (also ?? "") ||
        check == (also2 ?? "")) {
      return true;
    } else {
      return false;
    }
  }

  static String convertDateFormatPop(String date, String currentFormat, String requiredFormat) {
    if (!checkString(date)) {
      try {
        DateTime tempDate = new DateFormat(currentFormat).parse(date);
        return new DateFormat(requiredFormat).format(tempDate);
      } catch (e) {
        Utils.showLog("log", e.toString());
        return "";
      }
    } else
      return "";
  }

  static DateTime checkTokenExpired({required String token}) {
    final payload = _parseJwt(token);
    final exp = payload['exp'];

    final expiryDate = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
    Utils.showLog("log", 'Token expires at: $expiryDate');
    Utils.showLog("log", 'Current Time: ${DateTime.now()}');
    return expiryDate;
  }

  static Map<String, dynamic> _parseJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      throw Exception('Invalid JWT token');
    }

    final payload = parts[1];
    final normalized = base64Url.normalize(payload);
    final payloadMap = json.decode(utf8.decode(base64Url.decode(normalized)));

    if (payloadMap is! Map<String, dynamic>) {
      throw Exception('Invalid payload');
    }

    return payloadMap;
  }

  static String convertDateFormat(String date, String currentFormat, String requiredFormat) {
    if (!checkString(date)) {
      try {
        DateTime tempDate = DateFormat(currentFormat).parse(date);
        return DateFormat(requiredFormat).format(tempDate);
      } catch (e) {
        if (kDebugMode) {
          Utils.showLog("log", e.toString());
        }
        return "";
      }
    } else {
      return "";
    }
  }

  static bool isToastShowing = false;

  static showToast(String msg, {Color? bgColor, Color? textColor, Toast? toastLength}) {
    bgColor = bgColor ?? Colors.black38;
    textColor = textColor ?? Colors.white;
    if (isToastShowing) return;
    isToastShowing = true;
    Utils.showLog("log", msg);
    Fluttertoast.showToast(
      msg: msg,
      toastLength: toastLength ?? Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: bgColor,
      textColor: textColor,
      fontSize: Utils.getSize(16.0),
    );
    Future.delayed(const Duration(milliseconds: 1500), () async {
      isToastShowing = false;
    });
  }

  static String getStringIfNull(String check, String returnValue) {
    if (Utils.checkString(check.toString())) {
      return returnValue;
    } else {
      return check.toString();
    }
  }

  static Future<dynamic> isNetWorkConnected() async {
    try {
      if (kIsWeb) {
        return true;
      } else {
        final result = await InternetAddress.lookup('google.com');
        if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
          return true;
        } else {
          return false;
        }
      }
    } on SocketException catch (_) {
      return false;
    }
  }

  static DateTime parseDate(String date, String format) {
    try {
      return DateFormat(format).parse(date);
    } catch (e, s) {
      showLog(e, s);
      return DateTime.now();
    }
  }

  static String formatDate(DateTime date, String format) {
    try {
      return new DateFormat(format).format(date);
    } catch (e, s) {
      showLog(e, s);
      return "";
    }
  }


  String formatCustomDateForFeedback(DateTime date) {
    // Day suffix
    Utils.showLog("DateTime", date.toString());
    String getDaySuffix(int day) {
      if (day >= 11 && day <= 13) return 'th';
      switch (day % 10) {
        case 1:
          return 'st';
        case 2:
          return 'nd';
        case 3:
          return 'rd';
        default:
          return 'th';
      }
    }

    // Month abbreviations
    const List<String> monthNames = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    int day = date.day;
    String suffix = getDaySuffix(day);
    String month = monthNames[date.month];
    int year = date.year;

    // Format hour and minute
    int hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    String minute = date.minute.toString().padLeft(2, '0');
    String period = date.hour >= 12 ? 'pm' : 'am';

    return '$day$suffix $month, $year . ${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  String formatDateToDayMonthYear(DateTime date) {
    String getDaySuffix(int day) {
      if (day >= 11 && day <= 13) return 'th';
      switch (day % 10) {
        case 1:
          return 'st';
        case 2:
          return 'nd';
        case 3:
          return 'rd';
        default:
          return 'th';
      }
    }

    // Lowercase month abbreviations
    const List<String> monthNames = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    int day = date.day;
    String suffix = getDaySuffix(day);
    String month = monthNames[date.month];
    int year = date.year;

    return '$day$suffix, $month $year';
  }

  static String getCurrentDateWithTime() {
    return new DateFormat(sqlDateFormat).format(DateTime.now());
  }

  static String getDisplayFormatDate(DateTime fromDate, format) {
    return DateFormat(format).format(fromDate);
  }


  static String getFileType(String name) {
    String temp = "";
    if (!Utils.checkString(name.toString())) {
      if (name.toString().toLowerCase().contains(".pdf")) {
        //pdf file
        temp = "Document";
      } else if (name.toString().toLowerCase().contains(".xlsx") ||
          name.toString().toLowerCase().contains(".xlsm") ||
          name.toString().toLowerCase().contains(".xlsb") ||
          name.toString().toLowerCase().contains(".xltx") ||
          name.toString().toLowerCase().contains(".xltm") ||
          name.toString().toLowerCase().contains(".xls") ||
          name.toString().toLowerCase().contains(".xlt") ||
          name.toString().toLowerCase().contains(".xml") ||
          name.toString().toLowerCase().contains(".xlam") ||
          name.toString().toLowerCase().contains(".xla") ||
          name.toString().toLowerCase().contains(".xlw") ||
          name.toString().toLowerCase().contains(".xlr")) //excel file
      {
        temp = "Document";
      } else if (name.toString().toLowerCase().contains(".docx") ||
          name.toString().toLowerCase().contains(".doc") ||
          name.toString().toLowerCase().contains(".docm") ||
          name.toString().toLowerCase().contains(".dot") ||
          name.toString().toLowerCase().contains(".dotx")) //word file
      {
        temp = "Document";
      } else if (name.toString().toLowerCase().contains(".mp4") ||
          name.toString().toLowerCase().contains(".mov") ||
          name.toString().toLowerCase().contains(".wmv") ||
          name.toString().toLowerCase().contains(".avi") ||
          name.toString().toLowerCase().contains(".avchd") ||
          name.toString().toLowerCase().contains(".flv") ||
          name.toString().toLowerCase().contains(".f4v") ||
          name.toString().toLowerCase().contains(".swf") ||
          name.toString().toLowerCase().contains(".mkv") ||
          name.toString().toLowerCase().contains(".webm") ||
          name.toString().toLowerCase().contains(".mpeg-2")) //video file
      {
        temp = "Video";
      } else if (name.toString().toLowerCase().contains(".aac") ||
          name.toString().toLowerCase().contains(".mp3")) //Audio file
      {
        temp = "Audio";
      } else if (name.toString().toLowerCase().contains(".jpeg") ||
          name.toString().toLowerCase().contains(".jpg") ||
          name.toString().toLowerCase().contains(".png") ||
          name.toString().toLowerCase().contains(".gif") ||
          name.toString().toLowerCase().contains(".svg") ||
          name.toString().toLowerCase().contains(".webp") ||
          name.toString().toLowerCase().contains(".bmp") ||
          name.toString().toLowerCase().contains(".heif")) //image file
      {
        temp = "Image";
      } else {
        temp = "";
      }
    }
    return temp;
  }

  static String convertUtcToLocal(String utcString) {
    DateTime utcDateTime = DateTime.parse(utcString);
    DateTime localDateTime = utcDateTime.toLocal();
    String localIsoString = localDateTime.toIso8601String();

    return localIsoString;
  }
}

class FontFamily {
  static const String DMSans = "DMSans";
  static const String DMSerifText = "DMSerifText";
  static String selectedFont = DMSans;
  static String selectedSerifFont = DMSerifText;
}
