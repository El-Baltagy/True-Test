import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/all_shops.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/shop.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/shop_details/shop_details.dart';
import 'package:shop/app/utils/components.dart';

class ShopHomeViewModel {
  final Function() _refresh;

  ShopHomeViewModel(this._refresh);

  // ============= vars ==========
  final ShopsRepo _repo = ShopImp();
  static AllShopsResponse? _shopsData;

  bool _isBodyLoading = false;

  // ============= init ==========
  void init() async {
    _shopsData =  null;
    // if (_shopsData == null)
      _callApiFirstTime();
  }

  // ============= data ==========
  bool get isBodyBusy => _isBodyLoading;

  List<Shops> get shops => _shopsData?.data?.shops ?? [];

  // ============= taps ==========
  void onTapBack(context) => Navigator.of(context).pop();

  void onTapShop(Shops shop, context) => navigateTo(context: context, widget: ShopDetails(shop: shop));

  // ============= pagination ==========
  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  RefreshController get refreshController => _refreshController;

  void onRefresh() async {
    print("call onRefresh");
    await _getAllShops(page: 1, onLoad: false);
    _refreshController.refreshCompleted();
  }

  int get currentPage => _shopsData?.data?.currentPage ?? 0;

  int get lastPage => _shopsData?.data?.lastPage ?? 0;

  bool isLastPage() => lastPage <= currentPage;

  void onLoading() async {
    if (!isLastPage()) {
      await _getAllShops(page: currentPage + 1, onLoad: true);
    } else {
      // await Future.delayed(const Duration(milliseconds: 5000));
    }
    _refreshController.loadComplete();
  }

  void _callApiFirstTime() async {
    _setBodyBusy(true);
    await _getAllShops(page: 1, onLoad: false);
    _setBodyBusy(false);
  }

  Future _getAllShops({int page = 1, bool onLoad = true}) async {
    print("_getAllShops  onLoad : $onLoad");
    (await _repo.getAllShops(page)).fold(
      (l) => l.showToast(),
      (r) {
        if (!onLoad) _shopsData = r;
        if (onLoad) _shopsData?.data?.shops?.addAll(r.data?.shops ?? []);
        _shopsData?.data?.currentPage = r.data?.currentPage;
        _refresh();
      },
    );
  }

// ============= privet ==========
  void _setBodyBusy(bool busy) {
    _isBodyLoading = busy;
    _refresh();
  }
}
