
import 'dart:io';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../data/models/packages.dart';
import '../../../../translations/locale_keys.g.dart';
import 'coin_package_repo.dart';

class BillingManager {
  BillingManager._();

  static final BillingManager _instance = BillingManager._();

  static BillingManager get instance => _instance;


  List<ProductDetails> products = [];


  bool _loadProductsLoading = false;



  AllPackages? allPackages;
  CoinsImp coinsImp=CoinsImp.getInstance();
Future<void>getAllPackages() async {

    if(allPackages==null||products.isEmpty){
      var res=await coinsImp.getPackages();
      res.fold((l) {
        print('errorrrrrrrrrrrrrrrrrrrrrrrrr');

      }, (r) async {
        allPackages=r;
          ProductDetailsResponse response = await InAppPurchase.instance.queryProductDetails(
          allPackages!.data!.map((e) => (Platform.isAndroid?e.googlePayId:e.applePayId).toString()).toList().toSet(),

        ); // gat ids info
        products = response.productDetails;


      });
    }

}




  Future<void> pay({
    required int packageId,
    required  String  productID,
    required void Function(bool) callBackAction,

  }) async {

     try {
       await  getAllPackages();

        Package package=allPackages!.data!.firstWhere((element) => element.id ==packageId);
     var res = await coinsImp.generatePaymentReference(
        packageId:packageId,
        productID: productID ,
        paymentProductType:package.googlePayId.toString() ,
     );
    res.fold(
          (l) {
        callBackAction(false);
      },
          (r) async {

             String storeKeyId=(Platform.isAndroid?package.googlePayId:package.applePayId).toString();

             int index = products.indexWhere((element) => element.id == storeKeyId);

             if(index == -1) return;
             ProductDetails indexOfProduct = products[index] ;


            InAppPurchase.instance.purchaseStream.listen((l) {
              int index = l.indexWhere((element) => element.productID == storeKeyId);
              if(index == -1) return;
              var item = l[index];
              
              _listenToPurchaseUpdated( item,
                paymentRefrence:  r.data?.toString()??'' ,
                callBackAction: callBackAction,
             );
            },

            );

            final PurchaseParam purchaseParam = PurchaseParam(productDetails: indexOfProduct);
            await InAppPurchase.instance.buyConsumable(  purchaseParam: purchaseParam);
       }, // recall coins api to update user coins
    );

    }catch (e ) {

      print('error payment......................\n\n\n\n\n\n ${ e.toString()}');
     }

  }



  void _listenToPurchaseUpdated(PurchaseDetails purchaseDetails, {
    required String paymentRefrence,
     required void Function(bool) callBackAction}
      ) {

    switch (purchaseDetails .status) {
      case PurchaseStatus.purchased:

        _callServerDonePayment(purchaseDetails ,
            paymentRefrence: paymentRefrence,
            callBackAction: callBackAction     );
        print('purchased..........................................................');
    // }
      case PurchaseStatus.error:
        callBackAction(false);
        // if(isPayNow){
        _finishPaymentOnGoogle(purchaseDetails );
        print('error l..........................................................');
    // }

      case PurchaseStatus.canceled:
        callBackAction(false);
        // if(isPayNow){
        _finishPaymentOnGoogle(purchaseDetails );
        print('canceled l..........................................................');
    // }
      case PurchaseStatus.restored:
      case PurchaseStatus.pending:
        print('pending..........................................................');
    }



  }
  void _finishPaymentOnGoogle(PurchaseDetails product) async {
    await InAppPurchase.instance.completePurchase(product);
   }

  void _callServerDonePayment(PurchaseDetails product,{

    required String paymentRefrence,

    required void Function(bool)callBackAction
  }) async {
    _finishPaymentOnGoogle(product);
    if (paymentRefrence=="SuccessCreated") {
      callBackAction(true);
    } else{
      var res = await coinsImp.finishPayment( paymentRefrence: paymentRefrence );
      res.fold((l) =>   callBackAction(false), (r) =>  callBackAction(true));
    }

   }




}
class PackageServerInfo {
  int id = Random().nextInt(999999);
  String serverHash, packageId;

  PackageServerInfo({required this.serverHash, required this.packageId});

  @override
  String toString() => 'PackageServerInfo{id: $id, serverHash: $serverHash, packageId: $packageId}';
}