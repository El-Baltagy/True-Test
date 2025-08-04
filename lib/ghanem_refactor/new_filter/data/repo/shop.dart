import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/all_shops.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/shop_details.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class ShopsRepo {
  Future<Either<Failure, AllShopsResponse>> getAllShops(int page);

  Future<Either<Failure, ShopDetailsResponse>> shopDetails(int id);
}

class ShopImp implements ShopsRepo {
  @override
  Future<Either<Failure, AllShopsResponse>> getAllShops(int page) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.allShops,
      asObject: (e) => AllShopsResponse.fromJson(e),
      method: DioMethod.get,
      page: page,
    );
  }

  @override
  Future<Either<Failure, ShopDetailsResponse>> shopDetails(int id) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.shopDetails(id),
      asObject: (e) => ShopDetailsResponse.fromJson(e),
      method: DioMethod.get,
    );
  }
}
