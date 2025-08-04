import 'package:flutter/cupertino.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/main.dart';

class AAA {
  AAA._();

  static Widget get splashWidget => Center(
        child: Image.asset('assets/images/splash.jpeg', fit: BoxFit.contain, width: navigatorKey.currentContext!.width*.8),
      );
}
