import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

class GooglePlayBullingManager {
  final Function(PurchaseDetails product, String serverHash1) onDone; // call function after purchase complete
  final Function() onCancel;
  final String serverHash;
  bool _hasListner = false;

  GooglePlayBullingManager( {required this.onDone,required this.onCancel, required this.serverHash});

  late StreamSubscription<List<PurchaseDetails>> _subscription;

  void startStream() {
    if (_hasListner) return;
    print("_listenToPurchaseUpdated 1");

    _subscription = InAppPurchase.instance.purchaseStream.listen((List<PurchaseDetails> purchaseDetailsList) {
      print("_listenToPurchaseUpdated 2");

      _listenToPurchaseUpdated(purchaseDetailsList);
    });
    _hasListner = true;
  }

  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    print("from _listenToPurchaseUpdated");
    print("purchaseDetailsList.length ${purchaseDetailsList.length}");
    print("purchaseDetailsList.length $purchaseDetailsList");

    for (int i = 0; i < purchaseDetailsList.length; i++) {
      print("PurchaseStatus.error ${PurchaseStatus.error}");
      print("PurchaseStatus.error ${purchaseDetailsList[i].productID}");
      print("PurchaseStatus.error ${purchaseDetailsList[i].purchaseID}");
      print("PurchaseStatus.error ${purchaseDetailsList[i].verificationData}");
      print("purchaseDetailsList[$i].status ${purchaseDetailsList[i].status}");
      print("purchaseDetailsList[$i].status ${purchaseDetailsList[i].error?.code}");
      print("purchaseDetailsList[$i].status ${purchaseDetailsList[i].error?.message}");
      if (purchaseDetailsList[i].status == PurchaseStatus.purchased) {
        onDone(purchaseDetailsList[i], serverHash); // on success call event
        stopStream();
      }
      if (purchaseDetailsList[i].status != PurchaseStatus.pending) {
        onCancel();
        stopStream();
      }
    }
  }

  Future stopStream() async {
    if (_hasListner) await _subscription.cancel();
    print("stopStream");
  } // cancel the subscription

  Future<List<ProductDetails>> _loadProducts(List<String> ids) async {
    final ProductDetailsResponse response = await InAppPurchase.instance.queryProductDetails(ids.toSet()); // gat ids info
    List<ProductDetails> products = response.productDetails;
    return products;
  }

  Future<bool> payWithGoogle({required String id, required List<String> ids}) async {
    print("stopStream");
    print("stopStream $id");
    print("stopStream $ids");
    bool success = false;
    if (!ids.contains(id)) return success; // id not found in the list so the pay will not work
    startStream();
    String packageId = ids.firstWhere((e) => e == id);
    final List<ProductDetails> list = (await _loadProducts([packageId]));
    if (list.isNotEmpty) {
      final PurchaseParam purchaseParam = PurchaseParam(productDetails: list.first);
      success = await InAppPurchase.instance.buyConsumable(purchaseParam: purchaseParam);
    }
    // stopStream();
    return success;
  }

}
