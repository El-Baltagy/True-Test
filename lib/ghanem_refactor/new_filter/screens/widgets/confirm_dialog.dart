import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_delete_product_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/custom_check_box.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';

class ConfirmDialog {
  ConfirmDialog._();

  static Future<String?> loginAccount(context) async {
    Map<String, String> keys = {
      "01066410518": "mahdy",
      "01099323104": "mohmed hassan",
    };
    return await showDialog(
      context: context,
      builder: (BuildContext context) {
        return
          PopScope(
            canPop: false,
            onPopInvoked: (didPop) {
          if (didPop) return;
          Navigator.of(context).pop(null);
          },
          child: AlertDialog(
            title: Text(LocaleKeys.changeSort.tr()),
            content: ListView.builder(
                shrinkWrap: true,
                itemCount: keys.length,
                itemBuilder: (_, i) => InkWell(
                      onTap: () => Navigator.of(context).pop(keys.keys.toList()[i]),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(keys.values.toList()[i]),
                            if ("01066410518" == keys.keys.toList()[i]) const Text("✔", style: TextStyle(color: Colors.green)),
                          ],
                        ),
                      ),
                    )),
          ),
        );
      },
    );
  }

  static Future<String?> sortBy({String? init}) async {
    Map<String, String> keys = {
      "newest": LocaleKeys.newest.tr(),
      "oldest": LocaleKeys.oldest.tr(),
      "lowest": LocaleKeys.lowest.tr(),
      "highest": LocaleKeys.highest.tr(),
    };
    return await showDialog(
      context: navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async {
            Navigator.of(context).pop(null);
            return false;
          },
          child: AlertDialog(
            title: Text(LocaleKeys.changeSort.tr()),
            content: SingleChildScrollView(
              child: Column(
                children: List.generate(
                    keys.length,
                    (i) => InkWell(
                          onTap: () => Navigator.of(context).pop(keys.keys.toList()[i]),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(keys.values.toList()[i]),
                                if (init == keys.keys.toList()[i]) const Text("✔", style: TextStyle(color: Colors.green)),
                              ],
                            ),
                          ),
                        )),
              ),
            ),
          ),
        );
      },
    );
  }

  static Future<bool> confirmChangeCategory({String? title, String? content}) async {
    return await showDialog(
      context: navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title ?? ''),
          content: Text(content ?? ''),
          actionsAlignment: MainAxisAlignment.spaceAround,
          actionsPadding: const EdgeInsets.only(bottom: 16),
          actions: [
            CustomButton(
              onPressed: () => Navigator.of(context).pop(false),
              buttonText: LocaleKeys.no.tr(),
              width: context.width * .3,
              height: 40,
              withBorder: true,
            ),
            CustomButton(
              onPressed: () => Navigator.of(context).pop(true),
              buttonText: LocaleKeys.yes.tr(),
              width: context.width * .3,
              height: 40,
            ),
          ],
        );
      },
    );
  }

  static Future showYouCantChangeMainCategory() async {
    return await _oneButtonDialog(title: '${LocaleKeys.warning.tr()} !', content: LocaleKeys.youCntChangeCategory.tr());
  }

  static Future showYouCantConfirmPrice() async {
    return await _oneButtonDialog(title: '${LocaleKeys.excuseMe.tr()} !', content: LocaleKeys.newPriceMustBeLower.tr());
  }

  // static Future<int> deleteOrSold(String productName) async {
  //   return await showDialog(
  //       context: navigatorKey.currentContext!,
  //       builder: (context) => Dialog(
  //           backgroundColor: Colors.white,
  //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
  //           alignment: Alignment.bottomCenter,
  //           insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
  //           child: CustomDialogWidget(
  //             msgStyle: const TextStyle(height: 2),
  //             title: LocaleKeys.areYouSureYouWantToDeleteThisProduct.tr(),
  //             msg: productName,
  //             titleStyle: const TextStyle(
  //               color: Colors.blueGrey,
  //               overflow: TextOverflow.ellipsis,
  //             ),
  //             actions: [
  //               Padding(
  //                 padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
  //                 child: IconsButton(
  //                   onPressed: () => Navigator.of(context).pop(0),
  //                   text: LocaleKeys.delete.tr(),
  //                   shape: OutlineInputBorder(
  //                       borderSide: const BorderSide(color: AppPalette.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
  //                   textStyle: const TextStyle(color: Colors.black),
  //                   padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
  //                 ),
  //               ),
  //               Padding(
  //                 padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
  //                 child: IconsButton(
  //                   onPressed: () => Navigator.of(context).pop(1),
  //                   text: LocaleKeys.productSold.tr(),
  //                   // iconData: Icons.done,
  //                   color: AppPalette.primary,
  //                   textStyle: const TextStyle(color: Colors.white),
  //                   shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
  //                   padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
  //                   // iconColor: Colors.white,
  //                 ),
  //               ),
  //             ],
  //             //   animationBuilder: lottie != null
  //             //       ? LottieBuilder.asset(
  //             //     lottie.toString(),
  //             //   )
  //             //       : null,
  //             //   customView: Dialogs.holder,
  //             //   color: Colors.white,
  //             // )
  //           )));
  // }

  static Future<DeleteReason?> deleteProductReason(String productName) async {
    return await showDialog(
      context: navigatorKey.currentContext!,
      builder: (context) => ConfirmDeleteProductDialog(productName: productName),
    );
  }

  static bool _value = false;

  static Future<int> doYouWantNotify() async {
    return await showDialog(
      context: navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return AlertDialog(
          // title: Text(title ?? ''),
          content: SizedBox(
            height: 205.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Lottie.asset("assets/lottie/notify.json", height: 50),
                Text(LocaleKeys.saveSearchHint.tr(), maxLines: 2),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CustomCheckbox(initValue: _value, onChanged: (b) => {_value = b}),
                    const SizedBox(width: 10),
                    Text(LocaleKeys.notifyMe.tr()),
                  ],
                ),
                Spacer(),
                // const SizedBox(height: 12),
                CustomButton(
                  onPressed: () => Navigator.of(context).pop(_value ? 1 : 0),
                  buttonText: LocaleKeys.save.tr(),
                  height: 45,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future _oneButtonDialog({String title = "", String content = ""}) async {
    return await showDialog(
      context: navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(child: Text(title)),
          content: Text(content, textAlign: TextAlign.center),
          actionsAlignment: MainAxisAlignment.spaceAround,
          actionsPadding: const EdgeInsets.only(bottom: 16),
          actions: [
            CustomButton(
              onPressed: () => Navigator.of(context).pop(false),
              buttonText: '${LocaleKeys.ok.tr()} ',
              width: context.width * .3,
              height: 40,
            ),
          ],
        );
      },
    );
  }
}
