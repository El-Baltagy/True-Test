import 'package:flutter/material.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/ui_services/toast_manager/toast_repo.dart';

class ToastManager {
  ToastManager._();

  static late final ToastRepo _toastRepo;
  static late final GlobalKey<NavigatorState> _navigatorKey;

  // call init function in main before app run
  static void init(ToastRepo toastRepo, GlobalKey<NavigatorState> navigatorKey) {
    _toastRepo = toastRepo;
    _navigatorKey = navigatorKey;
  }

  // give Failure object and will show correct type
  static void handelFailure(Failure failure) {
    if (failure.code == -1) return;
    switch (failure.type) {
      case TypeMsg.ok:
        success(failure.message);
        break;
      case TypeMsg.error:
        error(failure.message);
        break;
      case TypeMsg.warning:
        warning(failure.message);
        break;
    }
  }

  static Future<void> error(String msg) async {
    if (_navigatorKey.currentState != null) {
      await  _toastRepo.showError(msg, _navigatorKey.currentState!.context);
    }
  }

  static Future<void> warning(String msg) async {
    if (_navigatorKey.currentState != null) {
    await  _toastRepo.showWarning(msg, _navigatorKey.currentState!.context);
    }
  }

  static Future<void> success(String? msg) async {
    if (msg == null) return;
    if (_navigatorKey.currentState != null) {
      await _toastRepo.showSuccess(msg, _navigatorKey.currentState!.context);
    }
  }

  static void normal(String msg) {

    if (_navigatorKey.currentState != null) {
      _toastRepo.showNormalMsg(msg, _navigatorKey.currentState!.context);
    }
  }

  static Future<void> show1Sec(String msg) async {
    if (_navigatorKey.currentState != null) {
      await _toastRepo.show1Sec(msg, _navigatorKey.currentState!.context);
    }
  }
}
// enum _ToastType { normal, error, success, warning }
