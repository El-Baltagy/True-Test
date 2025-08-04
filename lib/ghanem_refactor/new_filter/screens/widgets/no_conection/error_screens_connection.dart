import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shop/app/utils/Themes.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/translations/locale_keys.g.dart';



class LottieAssets {
  static const String _bath = "assets/lottie/no_internet/";
  static String noInternetCloud = "${_bath}no_internet_cloud.json";
  static String noInternetMan = "${_bath}no_internet_man.json";
  static String noInternetMobile = "${_bath}no_internet_mobile.json";
}


class ErrorScreenConnection extends StatelessWidget {

    ErrorScreenConnection({super.key});
  final List<String> listImages = [
    LottieAssets.noInternetMobile,
    // LottieAssets.noInternetCloud,
    LottieAssets.noInternetMan,
  ];
  String get randomLotti => listImages[Random().nextInt(listImages.length)];
  @override
  Widget build(BuildContext context) {
    return PopScope(

      canPop: false,
      child: Scaffold(
        body: Column(
          children: [
           Spacer(),
            Lottie.asset(randomLotti),
            // SvgPicture.asset(
            //
            //   "assets/images/svg/404.svg",
            //    height: 250,
            //  ),
            SizedBox(height: 15.h,),

            Center(
              child: Padding(
                padding:  const EdgeInsets.all(15),
                child: Shimmer.fromColors(
                  baseColor: Colors.black,

                  highlightColor: AppColor.lightPrimary,
                  child:  Text(
                      LocaleKeys.notConnectedToInternet.tr(),
                      textAlign: TextAlign.center,
                      style:  const TextStyle(
                          color: AppColor.lightPrimary,
                          fontSize: 17.0,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'Poppins-Medium'),
                ),
              ),
            )),
            const Spacer(),
            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}
