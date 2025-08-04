import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/modules/app_layout/views/main_screens/home_screen.dart';

import '../../../../app/common/error_handler/failure.dart';
import '../../../../app/services/ui_services/toast_manager/tost_manager.dart';
import '../../../../main.dart';
import '../../../app/helpers/app_local_storage.dart';
import '../../app_layout/views/app_layout.dart';
import '../../packages/data/models/coin_package_response.dart';
import '../../packages/data/models/payment_hash.dart';
import '../../packages/data/repo/package_repo.dart';
import '../google_play_billing_manager.dart';
import 'dialog_payment_manager.dart';

class PackagesViewModelViewModel {
  final Function() _refresh;

  PackagesViewModelViewModel(this._refresh);

  // ============= vars ==========
  AllPackagesModel? _responsePackages;
  bool isBodyLoaded = false;

  // ============= init ==========
  void init() => fetchData();

  // ============= data ==========
  List<AllPackageResponseModel> get packages => _responsePackages?.data ?? [];


  void onTapPay(AllPackageResponseModel package) {
    print("onTapPay");
    print("onTapPay onTapPay ${package.googlePayId.toString()}");
    if (Platform.isAndroid) onTapPackageGoogle(package);
    if (Platform.isIOS) onTapPackageGoogle(package); // todo هي شغالة وخلاص دلوقتي
    DialogPaymentManager.showLoading();

    // if (Platform.isIOS) showToast(message: "no pay for ios now", state: ToastStates.error);
  }

  void onTapPackageGoogle(AllPackageResponseModel package) async {
    if (package.id == null || package.googlePayId == null) return;
    String? hashServer;
    Either<Failure, PaymentHashResponse>? res;
    // get server hash before calling google billing
    res = await PackageImp().generatePaymentReference(packageId: package.id!);
    // await DialogPaymentManager.showLoading();
    res.fold(
      (l) => l.printInfo("onTapPackage"),
      (r) => hashServer = r.data,
    );
    print("hashServer $hashServer");
    print("hashServer ${package.id}");
    print("hashServer ${AppLocalStorage.token}");
    if (hashServer == null) {
      ToastManager.normal('no hash server');
      // showToast(message: LocaleKeys.youCantBuyCoins.tr());
      return; // server refuse payment
    }
    // init google
    GooglePlayBullingManager googleServices = GooglePlayBullingManager(onCancel: _closeWait, onDone: _onGooglePurchaseDone, serverHash: hashServer!);
    await googleServices.payWithGoogle(id: package.googlePayId!, ids: [package.googlePayId!]);
  }

// ============= privet ==========
  void _closeWait() {
    Navigator.pop(navigatorKey.currentContext!);
  }

  void _onGooglePurchaseDone(PurchaseDetails product, String serverHash) async {
    print("_onGooglePurchaseDone");
    // this function will called when purchase done
    String googleToken = product.verificationData.serverVerificationData;
    print("_onGooglePurchaseDone");
    print("_onGooglePurchaseDone $serverHash");
    print("_onGooglePurchaseDone $googleToken");
    Either<Failure, bool>? res;
    // show loading dialog and call api to store google pay token
    // await DialogPaymentManager.showLoading(onTap: () async => res = await CoinsImp().finishGooglePay(googleToken: googleToken, serverHash: serverHash));
    res = await PackageImp().finishGooglePay(googleToken: googleToken, serverHash: serverHash);
    res.fold(
      (l) => ToastManager.handelFailure(l),
      (r) => successGooglePurchaseDone(r), // recall coins api to update user coins
    );
    Navigator.pop(navigatorKey.currentContext!);

  }

  void successGooglePurchaseDone(bool success) {
    if(success == true) {
      print("_onGooglePurchaseDone");
      print("_onGooglePurchaseDone $success");
      navigateTo(widget: const AppLayout(), context: navigatorKey.currentContext!);
    }else {}
  }


  Future callServerGooglePayDone() async {}

  Future<void> fetchData() async {
    isBodyLoaded = true;
    _refresh();
    var res = await PackageImp().getPackages();
    res.fold(
      (l) => print("error in fetchData gerPackages ${l.message}"),
      (r) => _responsePackages = r,
    );
    isBodyLoaded = false;
    _refresh();
  }
}
