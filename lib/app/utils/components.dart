import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/Themes.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/my_products_repo.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_delete_product_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:url_launcher/url_launcher.dart';
import 'app_palette.dart';
import 'dimensions.dart';

Future navigateTo({BuildContext? context, required Widget widget}) async {
  context ??= navigatorKey.currentContext!;
  await Navigator.of(context).push(MaterialPageRoute(builder: (context) => widget));
}

Widget? navigateReplaceTo({BuildContext? context, required Widget widget}) {
  context ??= navigatorKey.currentContext!;
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => widget));
  return null;
}

Widget? navigateAndFinish({BuildContext? context, required Widget widget}) {
  context ??= navigatorKey.currentContext!;
  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => widget), (route) => false);
  return null;
}

popIfUCan([BuildContext? context]) {
  // if (kDebugMode && _printNavigation) print("navigate popIfUCan");

  context ??= navigatorKey.currentContext!;
  if (Navigator.of(context).canPop()) Navigator.of(context).pop();
}

callNumber({required String phoneNumber}) async {
  // const number = phone; //set the number here
  // await FlutterPhoneDirectCaller.callNumber(phoneNumber);
  final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);

    await launchUrl(phoneUri);
}

AwesomeDialog showNotificationDialog({context, String? message, newOrder = false}) {
  return AwesomeDialog(
      padding: EdgeInsets.zero,
      customHeader: Icon(
        Icons.info,
        color: Themes.colorApp1,
        size: 80.sp,
      ),
      context: context,
      borderSide: const BorderSide(color: Themes.colorApp1),
      animType: AnimType.scale,
      autoHide: const Duration(seconds: 5),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          const SizedBox(height: 6),
          Text(
            newOrder ? 'Neue Bestellung' : 'Aktion erfolgreich',
            style: TextStyle(fontSize: 16.sp, fontFamily: 'Poppins-Regular', fontWeight: FontWeight.bold, color: Colors.black, height: 1.6),
            textAlign: TextAlign.center,
          ),
          Text(
            '$message',
            style: TextStyle(fontSize: 16.sp, fontFamily: 'Poppins-Regular', fontWeight: FontWeight.w300, color: Colors.black, height: 1.6),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 35),
        ]),
      ))
    ..show();
}

Future<bool> showNotification(BuildContext context, int productId, String productName) async {
  return await showDialog(
      context: context,
      builder: (context) =>

      PopScope(
          canPop: false,
          onPopInvoked: (didPop) {
            if(didPop) return;
            Navigator.of(context).pop(false);
          },
            child: Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
              alignment: Alignment.bottomCenter,
              insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
              child: CustomDialogWidget(
                msgStyle: const TextStyle(color: AppColor.black),
                title: "${LocaleKeys.productShowTimeHasExpired.tr()} ($productName)",
                msg: LocaleKeys.wantToRenewOrDelete.tr(),
                titleStyle: const TextStyle(color: AppColor.grey),
                actions: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: IconsButton(
                      onPressed: () async {
                        MyProductV2Cubit myProduct = MyProductV2Cubit.get(context);
                        HomeCubit homeCubit = HomeCubit.get(context);
                        Navigator.of(context).pop(true);
                        DeleteReason? reasonType = await ConfirmDialog.deleteProductReason(productName);
                        if (reasonType == null) return;
                        var res = await MyProductsImp().deleteProduct(productId: productId.toString(), reason: reasonType.getKey());
                        res.fold(
                          (l) => ToastManager.handelFailure(l),
                          (r) {
                            myProduct.deleteProductAfterEdit(productId);
                            homeCubit.deleteProductAfterEdit(productId);
                          },
                        );
                      },
                      text: LocaleKeys.delete.tr(),
                      // color: Colors.transparent,
                      shape: OutlineInputBorder(
                          borderSide: const BorderSide(color: AppColor.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                      textStyle: const TextStyle(color: Colors.black),
                      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: IconsButton(
                      onPressed: () async {
                        Navigator.of(context).pop(true);
                        var res = await MyProductsImp().renewProduct(productId);
                        res.fold(
                          (l) => ToastManager.handelFailure(l),
                          (r) {
                            ToastManager.success(r.message ?? '');
                          },
                        );
                      },
                      text: LocaleKeys.renew.tr(),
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
            ),
          ));
}
