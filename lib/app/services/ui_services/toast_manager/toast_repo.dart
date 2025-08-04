import 'package:flutter/material.dart';

abstract class ToastRepo {
  Future<void> showError(String msg, BuildContext context);

  Future<void> showSuccess(String msg, BuildContext context);

  Future<void> showWarning(String msg, BuildContext context);

  Future<void> showNormalMsg(String msg, BuildContext context);

  Future<void> show1Sec(String msg, BuildContext context);
}
