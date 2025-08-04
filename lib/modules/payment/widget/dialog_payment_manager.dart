import 'package:flutter/material.dart';

import '../../../../main.dart';
import 'buy_or_no_dialog.dart';
import 'loading_dialog.dart';

class DialogPaymentManager {
  DialogPaymentManager._();

  static BuildContext get _context => navigatorKey.currentContext!;

  static Future<bool> buyNow() async {
    return await showDialog(
        context: _context,
        builder: (_) => Center(
              child: Dialog(child: BuyOrNoDialog(onConfirm: (bool buyNow) => Navigator.of(_context).pop(buyNow))),
            ));
  }


  static Future<String?> showLoading({ Future Function()? onTap}) async {
    return await showDialog(context: _context, builder: (_) => Dialog(child: LoadingDialog(onTap: onTap)));
  }


}
