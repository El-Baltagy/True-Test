import 'dart:convert';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/aaa_clone/tr/codegen_loader.g.dart';
import 'package:shop/app/app.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/app_router.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/app/helpers/dio_helper.dart';
import 'package:shop/app/helpers/logger_helper.dart';
 import 'package:shop/app/services/ui_services/toast_manager/normal_toast_imp.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/shared/functions/static_function.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/dio_helper_v2.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';

import 'app/utils/app_palette.dart';
import 'ghanem_refactor/new_filter/data/models/auth/user_info.dart';

SharedPreferences? sharedPreferences;
LoginModel? _loginResponse;

UserInfoResponse? userInfoResponse;

LoginModel? get loginResponse => _loginResponse;

set loginResponse(LoginModel? newLoginResponse) {
  String? token = _loginResponse?.user?.token;
  _loginResponse = newLoginResponse;
  if (newLoginResponse?.user?.token == null && newLoginResponse != null) {
    _loginResponse?.user?.token = token;
  }
  CacheHelper.saveData(key: "loginResponse", value: json.encode(_loginResponse?.toJson()));
}


final navigatorKey = GlobalKey<NavigatorState>();

late final PendingDynamicLinkData? initialLink;

Future<void> main() async {
  // this line because there is no ssl certificate
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  await EasyLocalization.ensureInitialized();
  sharedPreferences = await SharedPreferences.getInstance();
  // Bloc.observer = MyBlocObserver();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColor.primary,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColor.primary,
    ),
  );
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  await Firebase.initializeApp();
  // Request notification permissions on Android
    try{
      FirebaseMessaging.instance.requestPermission();
    }catch(w){

    }

  initialLink = await FirebaseDynamicLinks.instance.getInitialLink();
  FirebaseDynamicLinks.instance.onLink.listen(
          (pendingDynamicLinkData) => StaticFunction.handleLinkData(pendingDynamicLinkData));


  await AppLocalStorage.init();
  await CacheHelper.init();

  // check token is null or no
  CacheHelper().getToken != null ? AppLocalStorage.token = CacheHelper().getToken : null;
  loginResponse = loginResponse.fromString(CacheHelper.getData(key: 'loginResponse'));
  if (CacheHelper().getLanguage != null) {
    AppLocalStorage.language = CacheHelper().getLanguage;
  }
   CurrencyChangeScreen.selectedCurrency = CacheHelper().getCurrency() ?? 3;

  LoggerHelper.init();
  DioHelper.init();
  DioHelperV2.init();
  if (Platform.isWindows) {
    // ToastManager.init(WindowsToastImp(), navigatorKey);
  } else {
    ToastManager.init(ToastNormalImp(), navigatorKey);
  }
  AppLocalStorage.token = await AppLocalStorage.getValue(AppConstants.userToken);
  loginResponse = loginResponse.fromString(CacheHelper.getData(key: 'loginResponse'));
  AppLocalStorage.user = await _getUserDataLocalStorage();


  runApp(
    EasyLocalization(
      assetLoader: const CodegenLoader(),
      supportedLocales: CloneSettings.supportedLocales,
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale(CloneSettings.startLang),
      child: MyApp(appRouter: AppRouter(),
          initialRoute: AppConstants.splashScreen),
    ),
  );
}

/// this class because there is no ssl certificate
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

Future<User?> _getUserDataLocalStorage() async {
  if (await AppLocalStorage.containsKey(AppConstants.userData)) {

    return User.fromJson(await AppLocalStorage.getMap(AppConstants.userData));
  }
  return null;
}
