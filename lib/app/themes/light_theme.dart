import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

class ThemeManager {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: false,
    /// main colors
    primaryColor: AppColor.primary,
    primaryColorLight: AppColor.lightPrimary,
    disabledColor: Colors.white,
    splashColor: AppColor.lightPrimary,
    scaffoldBackgroundColor: Colors.white,

    /// card theme
    cardTheme: CardThemeData(
      color: Colors.white,
      shadowColor: AppColor.shadowColor,
      elevation: 5,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.radiusDefault,
          ),
        ),
      ),
      margin: EdgeInsets.zero,
    ),
    iconTheme: IconThemeData(
      color: Colors.black,
      size: 24.sp,
    ),

    /// appBar theme
    appBarTheme: AppBarTheme(
      color: Colors.white,
      centerTitle: true,
      elevation: 5.0,
      shadowColor: AppColor.lightPrimary,
      actionsIconTheme: IconThemeData(
        color: Colors.white,
        size: Dimensions.fontSizeOverLarge,
      ),
      titleTextStyle: AppTextStyles.poppinsRegular.copyWith(
        color: AppColor.textColor,
        fontSize: Dimensions.fontSizeLarge,
      ),
      // systemOverlayStyle: const SystemUiOverlayStyle(
      //   statusBarColor: Colors.white,
      //   statusBarIconBrightness: Brightness.light,
      // ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColor.primary,
      elevation: 20.0,
      backgroundColor: Colors.white,
    ),

    /// button theme
    buttonTheme: const ButtonThemeData(
      shape: StadiumBorder(),
      disabledColor: AppColor.lightPrimary,
      buttonColor: AppColor.primary,
      splashColor: AppColor.lightPrimary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primary,
        textStyle: AppTextStyles.poppinsRegular.copyWith(
          fontSize: Dimensions.fontSizeLarge,
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            10.r,
          ),
          side: BorderSide(
            width: 1.0.w,
            color: Colors.transparent,
          ),
        ),
        elevation: 3,
      ),
    ),

    /// text theme
    textTheme: TextTheme(
        displayLarge: AppTextStyles.poppinsRegular.copyWith(
          fontSize: Dimensions.fontSizeOverLarge,
          color: Colors.black,
        ),
        displayMedium: AppTextStyles.poppinsRegular.copyWith(
          fontSize: Dimensions.fontSizeLarge,
          color: AppColor.lightBlack,
        ),
        bodyLarge: AppTextStyles.poppinsRegular.copyWith(
          color: AppColor.grey,
        ),
        bodySmall: AppTextStyles.poppinsRegular.copyWith(
          color: AppColor.primary,
        ),
        displaySmall: AppTextStyles.poppinsMedium.copyWith(
          color: Colors.black,
          fontSize: Dimensions.fontSizeExtraLarge,
        )),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: AppColor.lightPrimary,
      filled: true,
      contentPadding: EdgeInsets.all(Dimensions.paddingSizeDefault),
      hintStyle: AppTextStyles.poppinsRegular.copyWith(color: AppColor.grey,fontSize: 14),
      labelStyle: AppTextStyles.poppinsRegular.copyWith(color: AppColor.grey,fontSize: 14),
      errorStyle: AppTextStyles.poppinsRegular.copyWith(color: AppColor.error,fontSize: 14),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.transparent,
          width: Dimensions.borderSmallSmall,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.radiusDefault,
          ),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColor.grey,
          width: Dimensions.borderSmallSmall,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.radiusDefault,
          ),
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColor.error,
          width: Dimensions.borderSmallSmall,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.radiusDefault,
          ),
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColor.primary,
          width: Dimensions.borderSmallSmall,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.radiusDefault,
          ),
        ),
      ),
    ),
  );
}
