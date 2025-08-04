import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/app/utils/size_config.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/modules/app_layout/views/main_screens/home_screen.dart';
import 'package:shop/modules/app_layout/views/main_screens/my_products_screen.dart';
import 'package:shop/modules/app_layout/views/main_screens/wishList_screen.dart';
import 'package:shop/modules/app_layout/views/update_profile_v2/update_profile_v2.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../../app/services/shared_methods.dart';

part 'app_layout_state.dart';

class AppLayoutCubit extends Cubit<AppLayoutState> {
  AppLayoutCubit() : super(AppLayoutInitial());

  static AppLayoutCubit get(BuildContext context) => BlocProvider.of(context);
  int selectedLanguage = CacheHelper.getData(
    key: "langValue",
  ) ??
      2;
  int selectedIndex = 0;

  changeValueLanguage(int selectedLanguage) {
    this.selectedLanguage = selectedLanguage;
    emit(ChangeValueState());
  }

  onItemTapped(int index, context) {
    if (index == 3) {
      emit(OpenDrawer());

      return;
    }
    if (index != 0) {
      if (AppLocalStorage.token == null) {
        showDialogUMustLoginIfNotLogin();
        // Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
      } else {
        selectedIndex = index;
        emit(OnItemTappedState());
      }
    } else {
      selectedIndex = index;
      emit(OnItemTappedState());
    }
  }



  // List<BottomBarItem> get bottomNavigationBarItem => [
  //   BottomBarItem(
  //       icon: Padding(
  //         padding: const EdgeInsets.only(bottom: 5.0),
  //         child: Image.asset('assets/images/svg/Home.png', width: 22, height: 22 ),
  //       ),
  //       selectedIcon: Padding(
  //         padding: const EdgeInsets.only(bottom: 5.0),
  //         child: Image.asset('assets/images/svg/Star.png', width: 22, height: 22 ),
  //       ),
  //       // backgroundColor: const Color(0xffffffff),
  //       selectedColor: AppColor.primary,
  //       // unSelectedColor: Colors.black,
  //       title: Text(LocaleKeys.home.tr(),
  //           style: TextStyle(
  //             fontSize: SizeConfig.size(navigatorKey.currentContext!).width * .03,
  //           ))),
  //   BottomBarItem(
  //       icon: Padding(
  //         padding: const EdgeInsets.only(bottom: 5.0),
  //         child: Image.asset('assets/images/svg/Product.png', width: 22, height: 22 ),
  //       ),
  //       selectedIcon: Padding(
  //         padding: const EdgeInsets.only(bottom: 5.0),
  //         child: Image.asset('assets/images/svg/More.png', width: 22, height: 22 ),
  //       ),
  //       // backgroundColor: const Color(0xffffffff),
  //       // unSelectedColor: Colors.black,
  //       selectedColor: AppColor.primary,
  //       title: Text(LocaleKeys.favorite.tr(), style: TextStyle(fontSize: SizeConfig.size(navigatorKey.currentContext!).width * .03))),
  //   BottomBarItem(
  //       icon: Padding(
  //         padding: const EdgeInsets.only(bottom: 5.0),
  //         child: SvgPicture.asset('assets/images/svg/list-ul.svg', width: 22, height: 22, color: Colors.black),
  //       ),
  //       selectedIcon: Padding(
  //           padding: const EdgeInsets.only(bottom: 5.0),
  //           child: SvgPicture.asset('assets/images/svg/list-ul.svg', width: 22, height: 22, color: AppColor.primary)),
  //       // backgroundColor: const Color(0xffffffff),
  //       selectedColor: AppColor.primary,
  //       // unSelectedColor: Colors.black,
  //       title: Text(LocaleKeys.myProducts.tr(), style: TextStyle(fontSize: SizeConfig.size(navigatorKey.currentContext!).width * .03))),
  //   BottomBarItem(
  //       icon: Padding(
  //           padding: const EdgeInsets.only(bottom: 5.0),
  //           child: Image.asset("assets/images/menu.png", width: 22, height: 22, color: Colors.black)),
  //       selectedIcon: Padding(
  //           padding: const EdgeInsets.only(bottom: 5.0),
  //           child: Image.asset(
  //             "assets/images/menu.png",
  //             color: AppColor.primary,
  //             width: 22,
  //             height: 22,
  //           )
  //         // SvgPicture.asset('assets/images/svg/profile_user.svg', width: 22, height: 22, color: AppPalette.primary),
  //       ),
  //       // backgroundColor: const Color(0xffffffff),
  //       // unSelectedColor: Colors.black,
  //       selectedColor: AppColor.primary,
  //       title: Text(LocaleKeys.showMore.tr(), style: TextStyle(fontSize: SizeConfig.size(navigatorKey.currentContext!).width * .03))),
  // ];
}
