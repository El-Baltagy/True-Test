import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/services/no_internet_service.dart';
import 'package:shop/app/themes/light_theme.dart';
import 'package:shop/ghanem_refactor/business_logic/add_ads_poduct_cubit/add_ads_product_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/add_favorite_user_cubit/add_favorite_user_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/app_ui_cubit/app_ui_cubit.dart';
import 'package:shop/modules/app_layout/cubit/app_layout_cubit/app_layout_cubit.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/categories_cubit/categories_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/contact_us_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_favorite_user_cubit/my_favorite_user_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/profile_cubit/profile_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/update_profile_cubit/update_profile_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';

import 'package:shop/ghanem_refactor/business_logic/filter_result_cubit/filter_result_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/get_version_cubit/get_version_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/new_product_details_cubit/new_product_details_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/search_cubit/search_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/user_products_cubit/user_products_cubit.dart';
import 'package:shop/app/helpers/app_router.dart';
import 'package:shop/main.dart';

import '../ghanem_refactor/new_filter/screens/comment_views/data/cubit/clips_comments_cubit.dart';
import '../ghanem_refactor/new_filter/screens/video_player_story/data/cubit/comment_story_video_cubit/features_more_cubit.dart';
import '../ghanem_refactor/new_filter/screens/video_player_story/data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import '../ghanem_refactor/new_filter/screens/video_player_story/data/cubit/story_cubit/story_cubit.dart';
import '../ghanem_refactor/new_filter/screens/widgets/no_conection/error_screens_connection.dart';
import '../modules/add_edit_filter/dynamic_widgets/payment/billing_manager.dart';

class MyApp extends StatefulWidget {
  const MyApp({
    super.key,
    required this.appRouter,
    required this.initialRoute,
  });

  final AppRouter appRouter;
  final String initialRoute;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {

  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(analytics: analytics);



   @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    BillingManager.instance.getAllPackages();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  final String apiKey = "AIzaSyAL_RDg-PfMZ0Ge8qKALvPPdGTHldRL0cc";





  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MyFavoriteUserCubit()),
        BlocProvider(create: (context) => AddFavoriteUserCubit()),
        BlocProvider(create: (context) => UpdateProfileCubit()),
        BlocProvider(create: (context) => AppUiCubit()),
        BlocProvider<HomeCubit>(create: (context) => HomeCubit()),
        BlocProvider<AuthCubit>(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => CategoriesCubit()),
        BlocProvider(create: (context) => ContactUsCubit()),
        BlocProvider(create: (context) => ProfileCubit()),
        BlocProvider(create: (context) => WishlistCubit()),
        BlocProvider(create: (context) => AddAdsProductCubit()),
        BlocProvider(create: (context) => AppLayoutCubit()),
        BlocProvider(create: (context) => GetVersionCubit()),
        BlocProvider(create: (context) => CategoriesCubit()),
        BlocProvider(create: (context) => CategoriesCubit()),
        BlocProvider(create: (context) => MyProductV2Cubit()),
        BlocProvider(create: (context) => FilterResultCubit()),
        BlocProvider(create: (context) => NewProductDetailsCubit()),
        BlocProvider(create: (context) => SearchResultCubit()),
        BlocProvider(create: (context) => UserProductsCubit()),
        BlocProvider(create: (context) => StoryVideoCubit()),
        BlocProvider(create: (context) => MoreFeaturesCubit()),
        BlocProvider(create: (context) => StoryCubit()),
        BlocProvider(create: (context) => StoryVideoCubit()),
        BlocProvider(create: (context) => ClipsCommentsCubit()),
      ],
      child: ScreenUtilInit(
          designSize: const Size(360, 730),
          builder: (BuildContext context, Widget? child) {
            var fToastBuilder = FToastBuilder();
            return MaterialApp(
              // useInheritedMediaQuery: true,
              navigatorKey: navigatorKey,
              navigatorObservers: [
                observer
                // FirebaseAnalyticsObserver(analytics: analytics),
              ],
              // builder: DevicePreview.appBuilder,
              builder: (BuildContext context, Widget? child) {
                Widget child2 = child ?? const SizedBox();
                child2 = fToastBuilder(context, child2);
                return  child2;
              },
              // home: VerificationCodeScreen(),
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              locale: context.locale,
              debugShowCheckedModeBanner: false,
              title: CloneSettings.appNameEn,
              onGenerateRoute: widget.appRouter.generateRoute,
              initialRoute: widget.initialRoute,
              theme: ThemeManager.lightTheme,
            );
          }),
    );
  }
}
