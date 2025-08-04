import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/services/compress_file.dart';
import 'package:shop/app/services/typdef.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/auth/user_info.dart';
import 'package:shop/translations/locale_keys.g.dart';

enum UserType { shop, private }

class UpdateProfileRequest {
  fromInfo(UserInfo? info) {
    userName = info?.userName;
    userType = UserType.shop.fromString(info?.userType);
    oldImage = info.getImageUrl();
    userName = info?.userName;
    email = info?.email;
    phone = info?.phoneNumber?.substring(CloneSettings.loginPhoneCode.length);
    firstName = info?.firstName;
    lastName = info?.lastName;
    shopName = info?.shop?.shopName;
    shopLocation = info?.shop?.shopLocation;
    shopPhone = info?.shop?.shopPhone?.substring(CloneSettings.loginPhoneCode.length);
  }

  UserType? userType;
  File? image;

  String? userName;
  String? email;
  String? phone;
  String? firstName;
  String? lastName;
  String? shopName;
  String? shopLocation;
  String? shopPhone;

  String? oldImage;

  UpdateProfileRequest();

  Future<MapRequest> toRequest() async => {
        'user_name': userName,
        'email': email,
        if (phone != null) 'phone_number': CloneSettings.loginPhoneCode + phone!,
        'photo': (await _getImage()),
        'first_name': firstName,
        'last_name': lastName,
        'user_type': userType.getValue(),
        'shop_name': shopName,
        'shop_location': shopLocation,
        if (shopPhone != null) 'shop_phone': CloneSettings.loginPhoneCode + shopPhone!,
      };

  Future<MultipartFile?> _getImage() async {
    if (image == null) return null;
    var imgCompressed = await CompressImage.compressImage(image!);
    return MultipartFile.fromFile(
      imgCompressed.path,
      filename: imgCompressed.path.split('/').last,
    );
  }
}

extension UserTypeEx on UserType? {
  String getValue() => switch (this ?? UserType.private) {
        UserType.shop => "shop",
        UserType.private => "private",
      };

  String toStringForUser() => switch (this ?? UserType.private) {
        UserType.shop => LocaleKeys.shop.tr(),
        UserType.private => LocaleKeys.private.tr(),
      };

  UserType? fromString(String? txt) {
    if (txt == 'private') return UserType.private;
    if (txt == 'shop') return UserType.shop;
    return null;
  }

  UserType? fromTr(String? txt) {
    if (txt == LocaleKeys.private.tr()) return UserType.private;
    if (txt == LocaleKeys.shop.tr()) return UserType.shop;
    return null;
  }
}
