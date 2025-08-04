import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'dimensions.dart';

class Fonts {
  static const String poppins = "Poppins";
}

class AppTextStyles {
  //poppins
  static final TextStyle poppinsLight = TextStyle(
    color: AppColor.primary,
    fontFamily: Fonts.poppins,
    fontWeight: FontWeight.w300,
    fontSize: Dimensions.fontSizeDefault,
  );
  static final TextStyle caption = TextStyle(
    color: AppColor.grey,
    fontFamily: Fonts.poppins,
    fontWeight: FontWeight.w300,
    fontSize: Dimensions.fontSizeSmall,
  );
  static final TextStyle captionName = TextStyle(
    color: AppColor.grey,
    fontFamily: Fonts.poppins,
    fontWeight: FontWeight.bold,
    fontSize: Dimensions.fontSizeSmall,
  );
  static final TextStyle poppinsRegular = TextStyle(
    color: AppColor.primary,
    fontFamily: Fonts.poppins,
    fontWeight: FontWeight.w400,
    fontSize: Dimensions.fontSizeLarge,
  );

  static final TextStyle poppinsMedium = TextStyle(
    color: AppColor.primary,
    fontFamily: Fonts.poppins,
    fontWeight: FontWeight.w500,
    fontSize: Dimensions.fontSizeDefault,
  );
}
