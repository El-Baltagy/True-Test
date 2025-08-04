import 'package:flutter/material.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/data/repositories/auth_repo.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/onboarding/onboarding_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/onboarding/splash_screen.dart';
import 'package:shop/modules/auth/views/add_new_password.dart';
import 'package:shop/modules/auth/views/register/signup_screen.dart';

import '../../ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import '../../ghanem_refactor/new_filter/screens/user_products_screen/user_products_screen.dart';
import '../../ghanem_refactor/new_filter/screens/video_player_story/data/model/share_video_story_data_model.dart';
import '../../ghanem_refactor/new_filter/screens/video_player_story/views/story_video_single_screen/story_video_single_screen.dart';
import '../../main.dart';
import '../shared/functions/static_function.dart';

class AppRouter {
  late AuthRepo authRepo;

  // ignore: always_specify_types
  Route? generateRoute(RouteSettings settings) {
    print("generateRoute generateRoute generateRoute ");
    switch (settings.name) {
      case AppConstants.splashScreen:
        // ignore: always_specify_types
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
      case AppConstants.onBoardingScreen:
        // ignore: always_specify_types
        return MaterialPageRoute(
          builder: (_) => const OnBoardingScreen(),
        );
      case AppConstants.loginScreen:
        // ignore: always_specify_types
        return MaterialPageRoute(
          // ignore: always_specify_types
          builder: (_) => const LoginScreen(),
        );
      case AppConstants.signUpScreen:
        // ignore: always_specify_types
        return MaterialPageRoute(
          // ignore: always_specify_types
          builder: (_) => const SignUPScreen(),
        );
      case AppConstants.appLayout:
        // ignore: always_specify_types
        return MaterialPageRoute(
          // ignore: always_specify_types
          builder: (_) => const AppLayout(),
        );
      case AppConstants.forgetPasswordScreen:
        // ignore: always_specify_types

      case AppConstants.addNewPasswordScreen:
        // ignore: always_specify_types
        return MaterialPageRoute(
          // ignore: always_specify_types
          builder: (_) => const AddNewPassword(),
        );
    }
    return null;
  }
}
