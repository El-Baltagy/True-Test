import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:motion_toast/motion_toast.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../app/utils/app_palette.dart';

abstract class Dialouges{

      static showAlertDialog(
      context, {
        required String content,
        VoidCallback? callBack,
      }) =>
      showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) => Theme(
          data: ThemeData.light(),
          child: CupertinoAlertDialog(
            title:
            Text(LocaleKeys.cancel.tr()),
            content: Text(content),
            actions: <CupertinoDialogAction>[
              CupertinoDialogAction(
                textStyle:   TextStyle(color: AppColor.white),
                onPressed: ()=>Navigator.pop(context)
                , child: Text(
                LocaleKeys.cancel.tr(),
                  style: TextStyle(
                      color: AppColor.black
                  )
              ),
              ),
              CupertinoDialogAction(
                textStyle:   TextStyle(color: AppColor.lang),
                isDefaultAction: true,
                onPressed: () {
                  /// toDo : adjust suitable permission

                  if (callBack!=null) {
                     callBack();
                  }
                  Navigator.pop(context);

                },
                child: Text(LocaleKeys.settings.tr(),
                style: TextStyle(
                  color: AppColor.primary
                ),
                ),
              ),
            ],
          ),
        ),
      );
  static void showError(String msg) {
    _showToast(msg, Colors.red);
  }

  static void showSuccess(String msg) {
    _showToast( msg, Colors.green);
  }

  static void showWarning(String msg) {
    _showToast( msg, Colors.orangeAccent.shade200);
  }

  static _showToast( message,Color backgroundColor, [Color fontColor = Colors.white]) {
    return Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 3,
        backgroundColor: backgroundColor,
        textColor: fontColor,
        fontSize: 15.sp);
  }
  static Future<void> customFlutterToast(toast)async{
  await  Fluttertoast.showToast(
      msg: toast,
      fontSize: 15,
      backgroundColor: AppColor.primary,
      gravity: ToastGravity.BOTTOM,
      textColor: AppColor.white,
      timeInSecForIosWeb: 1,
      toastLength: Toast.LENGTH_SHORT,

    );
  }
  static Color toastColor(ToastStates state) {
    Color color;
    switch (state) {
      case ToastStates.success:
        color = Colors.green;
        break;
      case ToastStates.error:
        color = Colors.red;
        break;
      case ToastStates.warning:
        color = Colors.amber;
        break;
      case ToastStates.info:
        color = Colors.grey;
        break;
    }
    return color;
  }
  // static motionToastViewer({required String msg,
  //   required ToastStates toastStates,
  //   required BuildContext context}){
  //   (toastStates==ToastStates.error?
  //   MotionToast.error(
  //     title: const Text("Error"),
  //     description: Text(msg),
  //   ):
  //   toastStates==ToastStates.success?
  //   MotionToast.success(
  //     title: const Text("Success"),
  //     description: Text(msg),
  //   )
  //       :toastStates==ToastStates.warning?
  //   MotionToast.warning(
  //     title: const Text("Warning"),
  //     description: Text(msg),
  //   ):MotionToast.info(
  //     title: const Text("info"),
  //     description: Text(msg),
  //   )
  //   ).show(context);
  // }
}
enum ToastStates { success, error, warning,info }