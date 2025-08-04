import 'dart:io';
 import '../../../../data/models/packages.dart';
import 'billing_manager.dart';
import 'coin_package_repo.dart';

class Payment{

  bool _isPayNow = false;
  Future<void> makePay(AllPackages allPackages,Package package) async {
    if (_isPayNow) return ;


      _isPayNow = true;
    // if (package.id == null || package.googlePayId == null) return showToast(message: LocaleKeys.WeDidNotReceiveTheExpectedData.tr());
    // var res = await CoinsImp().generatePaymentReference(
    //     packageId: package.id!, productID: '', paymentProductType:PaymentProductType.slider  );
    // res.fold(
    //       (l) {
    //     l.printInfo("onTapPackage");
    //    },
    //       (r) async{
    //     // if (r.data == null) return showToast(message: LocaleKeys.youCantBuyCoins.tr(),state: ToastStates.error); // server refuse payment
    //     List<String?> allPackagesIds = allPackages .data?.map((e) => Platform.isAndroid ? e.googlePayId : e.applePayId).toList() ?? [];
    //
    //     // await BillingManager.instance.pay(packageId: package.googlePayId!,
    //     //
    //     //     serverHash: r.data!);
    //   },
    // );
    _isPayNow = false;
  }
}