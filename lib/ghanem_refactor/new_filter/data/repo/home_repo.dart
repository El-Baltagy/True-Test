import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class HomeRepo {
  Future<Either<Failure, ProductListResponse>> getHomeProduct(int page);

  // Future<Either<Failure, BannersResponse>> getHomeBanners();

}

class HomeImp implements HomeRepo {
  // @override
  // Future<Either<Failure, BannersResponse>> getHomeBanners() async {
  //   return await handleResponse(
  //     endPoint: ApiConstantsV2.banners,
  //     asObject: (e) => BannersResponse.fromJson(e),
  //     method: DioMethod.get,
  //   );
  // }

  @override
  Future<Either<Failure, ProductListResponse>> getHomeProduct(int page) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.recommendedProducts,
      asObject: (e) => ProductListResponse.fromJson(e),
      method: DioMethod.get,
      page: page,
     );
  }
}
