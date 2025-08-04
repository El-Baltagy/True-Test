import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shop/app/services/ui_services/toast_manager/toast_repo.dart';

class ToastNormalImp implements ToastRepo {
  @override
  Future<void> showError(String msg, BuildContext context) async {
   await _showToast(context, msg, Colors.red);
  }

  @override
  Future<void> showNormalMsg(String msg, BuildContext context) async {
    await _showToast(context, msg, Colors.white, Colors.black);
  }

  @override
  Future<void> showSuccess(String msg, BuildContext context) async {
    await _showToast(context, msg, Colors.green);
  }

  @override
  Future<void> showWarning(String msg, BuildContext context) async {
    await _showToast(context, msg, Colors.orangeAccent.shade200);
  }
  @override
  Future<void> show1Sec(String msg, BuildContext context) async {
    await _showToastV2(context, msg, Colors.white);
  }

  _showToastV2(context, message, Color backgroundColor) {
    var fToast = FToast();
    fToast.init(context);
    Widget toast = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        border: Border.all(color: Colors.grey.shade200, width: .3),
        color: backgroundColor,
      ),
      child: Row(
        children: [
          Image.asset("assets/icons/icon.png",width: 25,height: 25),
          const SizedBox(width: 5),
          Expanded(child: Text(message,textAlign: TextAlign.center)),
        ],
      ),
    );

    fToast.showToast(
      child: toast,
      fadeDuration: Duration.zero,
      gravity: ToastGravity.BOTTOM,
      toastDuration: const Duration(seconds: 1),
    );
  }
  Future<Future<bool?>>_showToast(context, message, Color backgroundColor, [Color fontColor = Colors.white]) async {
    await Fluttertoast.cancel();
    return Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 1,
        backgroundColor: backgroundColor,
        textColor: fontColor,
        fontSize: 16.0);
  }
}
