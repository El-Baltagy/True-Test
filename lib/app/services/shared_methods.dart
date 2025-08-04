// this method for only this project
import 'dart:math';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/app/common/error_handler/error_handler.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/dio_helper_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

// ==================== other ====================
Color get randomColor => Colors.primaries[Random().nextInt(Colors.primaries.length)];

void unFocusKeyboard() => FocusScope.of(navigatorKey.currentContext!).requestFocus(FocusNode());

// ==================== auth ====================
void showDialogUMustLoginIfNotLogin() {
  BuildContext context = navigatorKey.currentContext!;
  showDialog(
      context: context,
      builder: (context) => Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
            alignment: Alignment.bottomCenter,
            insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
            child: CustomDialogWidget(
              msgStyle: const TextStyle(height: 2),
              title: LocaleKeys.youHaveToLoginFirst.tr(),
              msg: LocaleKeys.loginAndSellBuy.tr(),
              titleStyle: const TextStyle(
                color: Colors.blueGrey,
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                  child: IconsButton(
                    onPressed: () async {
                      // addProductCubit.deleteProductItem(context,productId: product.id.toString(),isSold: '0');
                      Navigator.pop(context);
                    },
                    text: LocaleKeys.cancel.tr(),
                    // color: Colors.transparent,
                    shape: OutlineInputBorder(borderSide: const BorderSide(color: AppColor.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                    textStyle: const TextStyle(color: Colors.black),
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                  child: IconsButton(
                    onPressed: () {
                      //  addProductCubit.deleteProductItem(context,productId: product.id.toString(),isSold: '1');
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LoginScreen()));
                      // Navigator.pop(context);
                    },
                    text: LocaleKeys.login.tr(),
                    // iconData: Icons.done,
                    color: AppColor.primary,
                    textStyle: const TextStyle(color: Colors.white),
                    shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                    // iconColor: Colors.white,
                  ),
                ),
              ],
              customView: Dialogs.holder,
              color: Colors.white,
            ),
          ));
}

void showToastYouAreNotLoginAndNavigate() {
  ToastManager.warning(LocaleKeys.youHaveToLoginFirst.tr());
  navigateTo(context: navigatorKey.currentContext!, widget: const LoginScreen());
}

// ==================== dio ====================

Failure? _handleServerError(Map<String, dynamic> responseJson) {
  if (responseJson.containsKey("success")) {
    if (!responseJson["success"]) return Failure(500, responseJson['message'], TypeMsg.error);
  }
  if (responseJson.containsKey("errors")) return Failure(500, responseJson['errors'], TypeMsg.error);

  return null;
}

enum DioMethod { post, get, delete }

Future<Either<Failure, T>> handleResponse<T>({
  required String endPoint,
  dynamic data,
  DioMethod method = DioMethod.get,
  required T Function(Map<String, dynamic> map) asObject,
  CancelToken? cancelToken,
  Map<String, dynamic>? query,
  Map<String, dynamic>? headers,
  int? page,
}) async {
  try {



    query ??= {};
    if (page != null) query[ApiConstantsV2.paginationQuery] = page;
    Map<String, dynamic> json = {};
    Response? res;

    if (method == DioMethod.get) res = await DioHelperV2.getData(uri: endPoint, query: query,cancelToken: cancelToken,headers: headers);
    if (method == DioMethod.post) {
      res = await DioHelperV2.postData(uri: endPoint, cancelToken: cancelToken, data: data, query: query,headers: headers);
    }
    if (method == DioMethod.delete) res = await DioHelperV2.deleteData(uri: endPoint, data: data,cancelToken: cancelToken, query: query,headers: headers);

    if (res?.data is Map) json = res?.data ?? {};
    if (res?.data is! Map) return left(Failure(-63773, "500", TypeMsg.error));

    if (_handleServerError(json) != null) return left(_handleServerError(json)!);

    return right(asObject(json));
  } catch (e, s) {
    if (kDebugMode) print("ERROR IN handleResponse : $e \n\n$s");
    return left(ErrorHandlerCustom.handle(e).failure);
  }
}
