import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/strings.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/business_logic/profile_cubit/profile_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/auth.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/add_ads_screen/add_ads_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat_list/chat_list.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/saved_search/saved_seach.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/shop_home/shop_home.dart';
import 'package:shop/modules/app_layout/views/update_profile_v2/update_profile_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/user_screens/contact_us_screen.dart';
import 'package:shop/aaa_clone/languages_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/common_widgets/dialogs/confirm_alert_dialog_logout.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../modules/app_layout/views/main_screens/wishList_screen.dart';
import '../../../../modules/packages/view/widget/alert_add_package_user.dart';
import '../../screens/notification_screen/notify_view_model.dart';
import '../../screens/video_player_story/data/cubit/story_cubit/story_cubit.dart';
import '../../screens/widgets/common_widgets/appbar_search_row.dart';

class DrawerViewModel {
  final Function() _refresh;

  DrawerViewModel(this._refresh);

  BuildContext get _context => navigatorKey.currentState!.context;

  // ------------ data -----------

  bool get _isLoggedIn => loginResponse.isHaveToken;

  String get userName => _isLoggedIn ? loginResponse.fullName : LocaleKeys.guest.tr();

  String get userInfo => LocaleKeys.personalData.tr();

  String? get userImg => loginResponse.fullImgPath;

  void onTapProfile() => _isLoggedIn ? _openProfile() : loginPopup();

  void onTapShopHome() => _checkIfLoginOr(()=>navigateTo(context: _context, widget: const ShopHome()));

  void onTapSavedSearch() => _checkIfLoginOr(()=>navigateTo(context: _context, widget: const SavedSearch()));

  void onTapChat() => _checkIfLoginOr(()=>navigateTo(context: _context, widget: const ChatList()));

  void onTapAddAds() => _checkIfLoginOr(()=>navigateTo(context: _context, widget: const AddAdsScreen()));
  void onTapFav() => _checkIfLoginOr(()=>navigateTo(context: _context, widget: const WishListScreen()));

  void onTapLanguage() => navigateTo(context: _context, widget: const LanguagesScreen());

  void onTapCurrency() => navigateTo(context: _context, widget: const CurrencyChangeScreen());

  void onTapContactUs() => navigateTo(context: _context, widget: const ContactUsScreen());

  void onTapLogin() => navigateTo(context: _context, widget: const LoginScreen());

  void loginPopup(){
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
      return;
    }
  }
  void onTapLogout() async {
    bool response = await showDialog(
      context: navigatorKey.currentContext!,
      builder: (context) => ConfirmAlertDialogLogout(
        title: LocaleKeys.logoutConfirmation.tr(),
        confirmationButton: LocaleKeys.logout.tr(),
        cancelButton: LocaleKeys.cancel.tr(),
      ),
    );
    if (response) {
      BlocProvider.of<StoryCubit>(navigatorKey.currentContext!).myProductWithoutStoryResponseListModel = null;
      BlocProvider.of<ProfileCubit>(navigatorKey.currentContext!).logout();
      loginResponse = null;
      Navigator.of(navigatorKey.currentContext!).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
      NotificationViewModel. notifyResponse=null;
      AppBarSearchRow.notificationsCount=0;
    }
  }

  void onTapDelete() async {
    bool response = await showDialog(
      context: navigatorKey.currentContext!,
      builder: (context) => ConfirmAlertDialogLogout(
        title: LocaleKeys.delete.tr(),
        confirmationButton: LocaleKeys.delete.tr(),
        cancelButton: LocaleKeys.cancel.tr(),
      ),
    );
    if (response) {
      var res = await AuthImp().deleteAccount(loginResponse?.user?.email ?? '-1');
      res.fold(
        (l) => ToastManager.handelFailure(l),
        (r) {
          ToastManager.success(r.message ?? 'Your account deleted -_^');
          BlocProvider.of<ProfileCubit>(navigatorKey.currentContext!).logout();
          loginResponse = null;
          Navigator.of(navigatorKey.currentContext!).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
        },
      );
    }
  }

  late List<SettingInfo> listSettings = [
    SettingInfo(LocaleKeys.shops.tr(), Icons.shopping_basket_outlined, onTapShopHome),
    SettingInfo(LocaleKeys.savedSearch.tr(), Icons.bookmark_rounded, onTapSavedSearch),
    SettingInfo(LocaleKeys.favorite.tr(), Icons.favorite, onTapFav),
    SettingInfo(LocaleKeys.chat.tr(), CupertinoIcons.chat_bubble_2_fill, onTapChat),
    SettingInfo(LocaleKeys.addAds.tr(), Icons.add_comment_sharp, onTapAddAds),
    SettingInfo(LocaleKeys.language.tr(), Icons.language, onTapLanguage),
    if(CloneSettings.showCurrencyScreenInDrawer)SettingInfo(LocaleKeys.currency.tr(), Icons.money, onTapCurrency),
    SettingInfo(LocaleKeys.contactUs.tr(), Icons.contact_phone, onTapContactUs),
    if (loginResponse.isHaveToken) SettingInfo(LocaleKeys.logout.tr(), Icons.logout, onTapLogout),
    if (loginResponse.isHaveToken) SettingInfo(LocaleKeys.deleteAccount.tr(), Icons.delete_forever, onTapDelete),
    if (!loginResponse.isHaveToken) SettingInfo(LocaleKeys.login.tr(), Icons.login, onTapLogin),
  ];

  // ===================== privet =====================
  // void _openProfile() => navigateTo(context: _context, widget: PersonalDataScreen());
  // void _openProfile() => navigateTo(context: _context, widget: const UpdateProfileV2());
  void _openProfile() => Navigator.of(_context).push(MaterialPageRoute(builder: (context) => const UpdateProfileV2())).then((value) => _refresh());

  void _checkIfLoginOr(Function() orVoid){
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
      return;
    }
    orVoid();
  }

  void _checkIfLoginOrAndPackage(Function() orVoid){
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
      return;
    }
    if(AppStrings.isHavePackage == false){
      showDialog<void>(context: navigatorKey.currentState!.context,
        builder: (context) {
          return AlertPackageUser(
            namePaymentType: LocaleKeys.newPackageForAdvertisement.tr(),);
        },);
    }else {
      print('userInfoResponse userInfoResponse ${AppStrings.isHavePackage}');
      print('userInfoResponse userInfoResponse ${AppStrings.packageName}');
      print('userInfoResponse userInfoResponse ${AppStrings.packageId}');
      orVoid();
    }

  }

}

class SettingInfo {
  String name;
  IconData icon;
  Function()? onTap;

  SettingInfo(this.name, this.icon, [this.onTap]);
}
