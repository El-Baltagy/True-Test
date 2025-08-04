import 'package:flutter/material.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';

class CloneSettings {
  CloneSettings._();

  // static const Color primaryColor = Color.;
  // static const Color primaryColor = Color(0xFF1B424C);
  static const Color primaryColor =Color(0xFF1B424C);
  static const Color priceColor = Color(0xFF0c4615 );
  static const Color discountColor = Color(0xFF90cc31);
  // static const Color splashColor = Colors.white;FEFEFC
  static   Color splashColor = const Color.fromARGB(1, 254, 254, 252);
  static const String startLang = "en";
  static List<Locale> supportedLocales = const [Locale('ar'), Locale('en'), Locale('tr'), Locale('ru'), Locale('de'),  Locale('el'),  Locale('sq')];

  // =================== add filter =================
  static const String priceIcon = ""; // 💰
  // =================== product details =================
  static const useWhatsInProductDetails = true;

  // =================== app layout
  static const bool hasNotch = false;
  static const bool miniFloatingActionButton = true;

  // =================== register phone code
  static const String loginPhoneCode = "+90"; // todo change it in release
  static const String staticCodeContry = "+90"; // [static now]
  static String get staticCodeCountryPrefexTxt => "+90";

  // ===================
  // static const String baseUrl = 'https://shop.germaniatek.net/api/';
  static const String baseUrl = 'https://true-test-round2.germaniatek.net/api/';
  // static const String baseUrl = 'https://eng-dahi.germaniatek.net/api/';
   static const String packageNameDynamicLinks = 'com.germaniatek.kktc';

  // ===================
  static const String appNameEn = 'True Test 2';
  static const String appNameAr = 'True Test 2';
  static const String appNameGr = 'True Test 2';
  static const String currencyPriceAr = "ل.ت";
  static const String currencyPriceGr = "GRD";

  static bool showCurrencyScreenInDrawer = true;
  static String get currencyPriceEn => CurrencyChangeScreen.getCurrentCurrencyCode;
}
