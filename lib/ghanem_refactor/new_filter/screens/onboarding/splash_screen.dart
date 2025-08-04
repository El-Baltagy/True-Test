import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:shop/aaa_clone/aaa_widgets.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/app/helpers/app_local_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(const Duration(seconds: 3), () {
      FlutterNativeSplash.remove();
      Navigator.of(context).pushAndRemoveUntil(
          // todo just remove 1 comment to enable on boarding (not work 100%)
          // MaterialPageRoute(builder: (context) => (AppLocalStorage.token?.isEmpty ?? true) ? const OnBoardingScreen() :
          MaterialPageRoute(builder: (context) => (AppLocalStorage.token?.isEmpty ?? true) ? const AppLayout() : const AppLayout()),
          (route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration:   BoxDecoration(
          color: CloneSettings.splashColor,
        ),
        child: AAA.splashWidget,
      ),
    );
  }
}
