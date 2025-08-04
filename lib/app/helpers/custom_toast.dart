import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../utils/app_palette.dart';


// enum ToastStates { success, error, warning }
// Color toastColor(ToastStates state) {
//   Color color;
//   switch (state) {
//     case ToastStates.success:
//       color = Colors.green;
//       break;
//     case ToastStates.error:
//       color = Colors.red;
//       break;
//     case ToastStates.warning:
//       color = Colors.amber;
//       break;
//   }
//   return color;
// }

enum ToastStates { success, error, warning }
void showToast(
    {required String message, ToastStates state = ToastStates.success,
      Toast toastLength= Toast.LENGTH_SHORT}) =>
    Fluttertoast.showToast(
        msg: message,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 7,
        backgroundColor: toastColor(state),
        textColor: Colors.white,
        fontSize: 16.0.sp,
        toastLength: toastLength);


Color toastColor(ToastStates state) {
  Color color;
  switch (state) {
    case ToastStates.success:
      color = Colors.green;
      break;
    case ToastStates.error:
      color = Colors.red;
      break;
    case ToastStates.warning:
      color = AppColor.primary;
      break;
  }
  return color;
}

void customFlutterToast(String? msg){
  if(msg == null) return;
  Fluttertoast.showToast(
    msg: msg,
    fontSize: 15,
    backgroundColor: AppColor.colorAppGrey2,
    gravity: ToastGravity.BOTTOM,
    textColor: AppColor.white,
    timeInSecForIosWeb: 1,
    toastLength: Toast.LENGTH_SHORT,
  );
}

void customFlutterToastContactUs(msg){
  Fluttertoast.showToast(
    msg: msg,
    fontSize: 15,
    backgroundColor: AppColor.primary,
    gravity: ToastGravity.BOTTOM,
    textColor: AppColor.white,
    timeInSecForIosWeb: 1,
    toastLength: Toast.LENGTH_SHORT,
  );
}

// void showCustomToast(
//         {required String message,
//         required BuildContext context,
//         required ToastStates state,
//         dynamic duration = 7}) =>
//     Fluttertoast.showToast(
//         msg: message,
//         gravity: ToastGravity.CENTER,
//         timeInSecForIosWeb: 1,
//         backgroundColor: toastColor(state),
//         textColor: Colors.white,
//         toastLength: Toast.LENGTH_SHORT);
