import 'package:flutter/material.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/all_shops.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/shop_details.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/shop.dart';

class ShopDetailsViewModel {
  final Function() _refresh;
  final Shops _shop;

  ShopDetailsViewModel(this._refresh, this._shop);

  // ============= vars ==========
  final ShopsRepo _repo = ShopImp();
  ShopDetailsResponse? _shopDetailsResponse;

  bool _isBodyLoading = false;

  // ============= init ==========
  void init() async {
    _setBodyBusy(true);
    (await _repo.shopDetails(_shop.id ?? -1)).fold((l) => ToastManager.handelFailure(l), (r) => _shopDetailsResponse = r);
    _setBodyBusy(false);
  }

  // ============= data ==========
  bool get isBodyBusy => _isBodyLoading;

  List<ProductModel> get items => _shopDetailsResponse?.data?.products ?? [];

  String? get shopImage => _shopDetailsResponse?.data?.shop?.user.getImageUrl() ?? (_shop.user.getImageUrl());

  String get userName => _shopDetailsResponse?.data?.shop?.user?.getFullName() ?? (_shop.user?.getFullName() ?? '');

  String get shopName => _shopDetailsResponse?.data?.shop?.shopName ?? (_shop.shopName ?? '');

  String get shopLocation => _shopDetailsResponse?.data?.shop?.shopLocation ?? (_shop.shopLocation ?? '');

  String get shopPhone => _shopDetailsResponse?.data?.shop?.shopPhone ?? (_shop.shopPhone ?? '');

  // ============= taps ==========
  void onTapBack(context) => Navigator.of(context).pop();

// ============= privet ==========
  void _setBodyBusy(bool busy) {
    _isBodyLoading = busy;
    _refresh();
  }
}
