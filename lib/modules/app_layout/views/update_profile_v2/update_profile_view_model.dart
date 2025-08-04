import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/services/google_maps_2.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/app/utils/strings.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/auth/user_info.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/requests/update_profile.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/auth.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/change_password_screen.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/translations/locale_keys.g.dart';

class UpdateProfileViewModel {
  final Function() _refresh;

  UpdateProfileViewModel(this._refresh);

  // ============= vars ==========
  final AuthRepo _repo = AuthImp();
  bool _isBodyLoading = false;
  UpdateProfileControllers controllers = UpdateProfileControllers();
  final UpdateProfileRequest _request = UpdateProfileRequest();
  UserInfoResponse? userInfoResponse;
  // ============= init ==========
  void init() async {
    _setBodyBusy(true);
    (await _repo.getUserInfo()).fold(
      (l){}  ,
      (r) {
        _request.fromInfo(r.data);
        userInfoResponse = r;
        // print('userInfoResponse ${userInfoResponse?.data?.shop}');
        loginResponse.updateFrom(r);
      },
    );
    controllers.updateValuesFromRequest(_request);
    _setBodyBusy(false);
  }

// ============= data ==========
  bool get isBodyBusy => _isBodyLoading;
  final formKey = GlobalKey<FormState>();

  String? get initProfileImage => _request.oldImage;

  File? get initFile => _request.image;

  bool get isShop => _request.userType == UserType.shop;

  String? get initUserType => _request.userType.toStringForUser();

  List<String> get userTypes => UserType.values.map((e) => e.toStringForUser()).toList();

// ============= validate ==========
  String? validateNormal(String? txt) {
    if (txt == null || txt.isEmpty || txt.length <= 3) return LocaleKeys.requiredField.tr();
    return null;
  }

  String? validateEmail(String? txt) => ValidatorsImp.isValidEmail(txt) ? null : LocaleKeys.enter_a_valid_email.tr();

  String? validateName(String? txt) => ValidatorsImp.isValidName(txt) ? null : LocaleKeys.enter_a_valid_shop_name.tr();

  String? validateName2(String? txt) => ValidatorsImp.isValidName(txt) ? null : LocaleKeys.enter_a_valid_name.tr();

  String? validateMobile(String? txt) => ValidatorsImp.isValidPhoneNumber(txt) ? null : LocaleKeys.enter_a_valid_phone.tr();

// ============= onChange ==========
  void onChangeUserType(String? txt) {
    _request.userType = UserType.shop.fromTr(txt);
    /// todo: clear data when choose private and data is null from api
    if(_request.userType.getValue() == "private"){
      if(userInfoResponse?.data?.shop == null){
        controllers.shopName.clear();
        controllers.shopLocation.clear();
        controllers.shopPhone.clear();
        _refresh();
      }
    }
    print('_request.userType ${_request.userType.getValue()}');
    _refresh();
  }

  void onChangePhoto(File file) => _request.image = file;

  void onChangeFirstName(String? txt) => _request.firstName = txt;

  void onChangeLastName(String? txt) => _request.lastName = txt;

  void onChangePhone(String? txt) => _request.phone = txt;

  void onChangeEmail(String? txt) => _request.email = txt;

  void onChangeShopName(String? txt) => _request.shopName = txt;

  void onChangeShopLocation(String? txt) => _request.shopLocation = txt;

  void onChangeShopPhone(String? txt) => _request.shopPhone = txt;

// ============= taps ==========
  void onTapBack() => navigateAndFinish(widget: const AppLayout());

  void onTapChangePass() => navigateTo(widget: const ChangePasswordScreen());

  void onTapConfirm() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    _setBodyBusy(true);
    bool isOk = false;
    (await _repo.updateUserInfo(_request)).fold(
      (l) => ToastManager.handelFailure(l),
      (r) async {
        isOk = true;
        navigateTo(widget: const AppLayout());
        if (r.message != null) ToastManager.success(r.message!);
      },
    );
    if (isOk) (await _repo.getUserInfo()).fold((l) => null, (r) => loginResponse.updateFrom(r));
    // await Future.delayed(const Duration(milliseconds: 200));
    _setBodyBusy(false);
  }


  void getUserInfo() async {
    print('onTapCategory onTapCategory nullssss');
    (await _repo.getUserInfo()).fold(
          (l)  {},
          // (l) => ToastManager.handelFailure(l),
          (r) async {
            print('onTapCategory onTapCategory   package ${r.data?.firstName}');
            print('onTapCategory onTapCategory   package ${r.data?.shop?.shopName}');
            print('onTapCategory onTapCategory   package ${r.data?.lastPackage?.package?.name}');

            /// data package saved
            AppStrings.isHavePackage = r.data?.lastPackage == null ? false : true;
            AppStrings.packageId = r.data?.lastPackage?.package?.id.toString() ?? "";
            AppStrings.packageName = r.data?.lastPackage?.package?.name ?? "";

            print('onTapCategory onTapCategory   packagessss ${r.data?.shop?.shopName}');
            print('onTapCategory onTapCategory   packagessss ${r.data?.shop?.shopLocation}');
            print('onTapCategory onTapCategory   packagessss ${r.data?.shop?.shopPhone}');
            print('onTapCategory onTapCategory   packagessss ${r.data?.lastPackage?.package?.name}');

      },
    );
  }

  void onTapLocation(context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.zero,
        child: MapSample2(onConfirm: (_, __, name, ___) {
          _request.shopLocation = name;
          controllers.shopLocation.text = name;
        }),
      ),
    );
  }

// ============= privet ==========
  void _setBodyBusy(bool busy) {
    _isBodyLoading = busy;
    _refresh();
  }
}

class UpdateProfileControllers {
  updateValuesFromRequest(UpdateProfileRequest? req) {
    userName.text = req?.userName ?? '';
    firstName.text = req?.firstName ?? '';
    lastName.text = req?.lastName ?? '';
    phoneName.text = req?.phone ?? '';
    email.text = req?.email ?? '';
    shopName.text = req?.shopName ?? '';
    shopLocation.text = req?.shopLocation ?? '';
    shopPhone.text = req?.shopPhone ?? '';
  }

  UpdateProfileControllers();

  TextEditingController userName = TextEditingController();
  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController phoneName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController shopName = TextEditingController();
  TextEditingController shopLocation = TextEditingController();
  TextEditingController shopPhone = TextEditingController();
}
