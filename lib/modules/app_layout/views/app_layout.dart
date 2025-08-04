import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
 import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
   import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/data/models/login_model.dart';
  import 'package:shop/modules/app_layout/cubit/app_layout_cubit/app_layout_cubit.dart';
import 'package:shop/modules/app_layout/views/main_screens/home_screen.dart';
import 'package:shop/modules/app_layout/views/update_profile_v2/update_profile_view_model.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
 import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/user_products_screen/user_products_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/add_button_home_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/drawer/drawer_widget.dart';
 import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/cache_helper.dart';
 import 'package:shop/translations/locale_keys.g.dart';

import '../../../app/services/helper/messaging.dart';
import '../../../app/services/no_internet_service.dart';
import '../../../app/utils/strings.dart';
import '../../../ghanem_refactor/new_filter/screens/video_player_story/data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import '../../../ghanem_refactor/new_filter/screens/video_player_story/data/model/share_video_story_data_model.dart';
import '../../../ghanem_refactor/new_filter/screens/video_player_story/views/main_story_screen.dart';
import '../../../ghanem_refactor/new_filter/screens/video_player_story/views/story_video_single_screen/story_video_single_screen.dart';
 import '../../../ghanem_refactor/new_filter/screens/widgets/no_conection/error_screens_connection.dart';
import '../../../main.dart';
 import 'main_screens/my_products_screen.dart';
import 'main_screens/wishList_screen.dart';


 class AppLayout extends StatefulWidget {
  final int? index;

  const AppLayout({super.key, this.index});

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> with WidgetsBindingObserver {
  late StreamSubscription onTokenRefreshListen;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();


  bool _isDrawerOpened = false;
  bool _isDelay = false;
  Future _waitSec()async{
    await Future.delayed(const Duration(milliseconds: 200));
    _isDelay = false;
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  late final UpdateProfileViewModel _model = UpdateProfileViewModel(_refresh);
  bool isLoadingPay=false;


  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (v) async {
        if(_isDelay) return;
        _isDelay = true;

        AppLayoutCubit appLayoutCubit = BlocProvider.of<AppLayoutCubit>(context);
        if(_isDrawerOpened){

          Navigator.pop(context);
          await _waitSec();
          return;
        }
        if (appLayoutCubit.selectedIndex != 0) {

          appLayoutCubit.onItemTapped(0, context);
          await _waitSec();
          return;
        }
        bool? showDialogs = await areYouWantExitDialog(context);
        if (showDialogs ?? false) SystemNavigator.pop(animated: true);
        await _waitSec();
        // return showDialogs ?? false;
      },
      child: BlocConsumer<AppLayoutCubit, AppLayoutState>(
        listener: (c, s) {
          if (s is OpenDrawer) {
            scaffoldKey.currentState!.openDrawer();
          }
        },
        builder: (context, state) {
          AppLayoutCubit appLayoutCubit = AppLayoutCubit.get(context);
          // return Text("sss");
          return Scaffold(
            key: scaffoldKey,
            extendBody: true,
            drawer: listData.last.$3,
            onDrawerChanged: (v){
              _isDrawerOpened = v;
            },
            // drawer: Drawer(),
            body: listData[appLayoutCubit.selectedIndex].$3,
            floatingActionButton:appLayoutCubit.selectedIndex==2?null: AddButtonHomeWidget(controller: AddButtonHomeController( )),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white, // Background color
                  // gradient: LinearGradient(
                  //     begin:Alignment.topCenter,
                  //     end:Alignment.bottomCenter,
                  //     colors: [
                  //       Colors.white,
                  //       Colors.white
                  //     ]),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05), // Shadow color
                      blurRadius: 10, // Blur effect
                      spreadRadius: 1, // Spread effect
                      offset: const Offset(0, -3), // Position (negative for top shadow)
                    ),
                  ],
                ),
                child: Transform.translate(
                  offset: const Offset(0, 5),
                  child: Row(

                    children:List.generate(listData.length , (index) => Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                                appLayoutCubit.onItemTapped(index, context);
                                if (index==3) {
                                  for(int i=0;i<(StoryVideoCubit.get().controllerVideo?.clipsControllers??[]).length;i++ ){
                                    StoryVideoCubit.get().controllerVideo?.clipsControllers[i].player?.pause();
                                  }
                                  setState(() {

                                  });
                                }
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 4),
                            Image.asset(listData[index].$1 ,
                            width: 20,
                              height: 26,
                              color: appLayoutCubit.selectedIndex==index?
                             AppColor.primary:null,
                            ),
                                      const SizedBox(height:5),
                                      Container(
                                          // height: 3,
                                          constraints: const BoxConstraints(
                                            // maxWidth: 30
                                          ),
                                          child: Text( listData[index].$2,
                                          maxLines: 1,
                                            style: TextStyle(
                                              fontSize: 11.sp,
                                            ),
                                          )
                                      ),
                            const SizedBox(height: 10,)
                        ],
                                      ),
                      ),
                    )),
                  ),

                ),
              ),
            ),
          );
        },
      ),
    );
  }

List<(String,String,Widget)>  listData=[
  ("assets/images/svg/Home.png",LocaleKeys.home.tr(),const HomeScreen()),
  ("assets/images/svg/Product.png",LocaleKeys.myProducts.tr(),const MyProductsScreen()),
  ("assets/images/Instagram Reels.png",LocaleKeys.reels.tr(),const MainStoryScreen() ),
  ("assets/images/svg/More.png",LocaleKeys.menu.tr(),const DrawerWidget()),
  ];
  Future<bool?> areYouWantExitDialog(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(LocaleKeys.warning.tr()),
        content: Text(LocaleKeys.doYouQuit.tr()),
        actions: [
          ElevatedButton(
              onPressed: () {
                SystemNavigator.pop();
              },
              child: Text(LocaleKeys.yes.tr())),
          ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: Text(LocaleKeys.no.tr()))
        ],
      ),
    );
  }



  // late MyProductUserResponseModel myProductUserResponseModel = MyProductUserResponseModel();


  ValueNotifier<bool>notifierInit=ValueNotifier<bool>(false);
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    ConnectivityService.stopNotifier();
  }
  @override
  void initState() {
    super.initState();
    ConnectivityService.startConnectionNotifier(
    debounceDuration : const Duration(seconds: 1),
    showToasts: true, // Show toast notifications for connectivity changes
    onConnected: (){
  if(  notifierInit.value==true){
  HomeScreen.getRequiredFunctionAtInit();
  MyProductsScreen.getRequiredFunctionAtInit();

  }
    if (Navigator.canPop(context)  ) {
    Navigator.pop(navigatorKey.currentState!.context);

    }
  notifierInit.value=false;
    },
    onDisconnected: () {
   if(notifierInit.value==false){
  notifierInit.value=true;
  }
    Navigator.push(navigatorKey.currentState!.context,
    MaterialPageRoute(builder: (context) =>  ErrorScreenConnection() ));
    },

    );

    /// get user info data from this service because check user if have a package or not
    print("loginResponse.isNotHaveToken${loginResponse.isNotHaveToken} ");
    if (loginResponse.isNotHaveToken == false) {
      print('loginResponse.isNotHaveToken');
      print('onTapCategory onTapCategory ${AppStrings.isHavePackage}');
      print('onTapCategory onTapCategory ${userInfoResponse?.data?.lastPackage?.package?.name}');

      _model.getUserInfo();
    }

   getShareApp();



    Messaging.initFCM();

    if (widget.index != null) {
      AppLayoutCubit appLayoutCubit = BlocProvider.of<AppLayoutCubit>(context);
      appLayoutCubit.onItemTapped(widget.index ?? 0, context);
    }
    if (AppLocalStorage.token == null) {
      // fetchLinkData();
    } else {
  ///.....................
      FirebaseMessaging.instance.getToken().then((value) {

        if (value != null) {

          if (fcmToken == null) {
            AuthCubit.get(context).updateFCMToken(value);
          }
        }
      }).catchError((e, s) {});
 ///.....................
      ///when token expires from firebase
      onTokenRefreshListen = FirebaseMessaging.instance.onTokenRefresh.listen((value) {
        AuthCubit.get(context).updateFCMToken(value);
        //  HalalLocationCubit.get(context).updateFCMToken(value);
      });

      FirebaseMessaging.instance.getInitialMessage();
      //FCM messages
      // setupInteractedMessage();

      WidgetsBinding.instance.addObserver(this);
    }

    setState(() {
      AppLocalStorage.language = CacheHelper().getLanguage ?? context.locale;
    });
  }

  void getShareApp (){

    if (initialLink != null){
      print('user id nameProduct nameProduct nameProductsssssssssssssss $initialLink');
      final Uri uri = initialLink!.link;
      final queryParams = uri.queryParameters;
      print('user id nameProduct queryParams queryParams $uri');
      print('user id nameProduct queryParams queryParams $queryParams');
      if (queryParams.isNotEmpty) {
        String? nameProduct = queryParams["name"];
        print('user id nameProduct nameProduct nameProduct');
        print(nameProduct);
        // print(nameProduct);
        if (nameProduct!.contains('NameUser')) {
          String? productId = queryParams["id"];
          String? userId = queryParams["user_id"];
          navigateTo(widget: UserProductsScreen(productId: userId));
          // verify the username is parsed correctly
          print("My users productId is: $productId");
          print("My users username is: $userId");
        }  else if (nameProduct.contains('NameProduct')) {
          String? productId = queryParams["id"];

          navigateTo(widget: ProductDetailsScreenV2(
            // product: ProductModel(),
              productId: productId));
          // verify the username is parsed correctly
          print("My users username is: $nameProduct");
        }else if (nameProduct.contains('videoStoryScreen')) {
          navigateTo(widget: StoryVideoSingleScreen(
            // product: ProductModel(),
            storyDataModel: ShareVideoStoryDataModel(
                productId: queryParams["productId"],
                storyId: queryParams["storyId"],
                videoPath: queryParams["videoPath"],
                userId: int.parse(queryParams["userId"] ?? ""),
                productName: queryParams["productName"],
                storyIsLike: bool.tryParse(queryParams["storyIsLike"]!),
                storyLikeNumberViews: int.tryParse(queryParams["storyLikeNumberViews"]!),
                storyNumberViews: queryParams["storyNumberViews"]),
            isShareStory: true,
          ),);
          // verify the username is parsed correctly
          print("My users videoStoryScreen is: ${queryParams["productId"]}");
          print("My users videoStoryScreen is: ${queryParams["videoPath"]}");
          print("My users videoStoryScreen is: ${queryParams["productName"]}");
        }else {
          navigateTo(widget: const AppLayout());
        }
      }
    }
  }
}
