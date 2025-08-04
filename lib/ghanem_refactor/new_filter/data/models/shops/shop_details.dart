import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/all_shops.dart';

class ShopDetailsResponse {
  bool? success;
  ShopDetailsData? data;
  String? message;

  ShopDetailsResponse({this.success, this.data, this.message});

  ShopDetailsResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? ShopDetailsData.fromJson(json['data']) : null;
    message = json['message'];
  }
}

class ShopDetailsData {
  Shops? shop;
  List<ProductModel>? products;

  ShopDetailsData({this.shop, this.products});

  ShopDetailsData.fromJson(Map<String, dynamic> json) {
    shop = json['shop'] != null ? Shops.fromJson(json['shop']) : null;
    if (json['products'] != null) {
      products = <ProductModel>[];
      json['products'].forEach((v) {
        products!.add(ProductModel.fromJson(v));
      });
    }
  }
}
