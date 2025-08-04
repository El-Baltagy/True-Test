import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

import '../models/product_details_model/product_details_model.dart';
import '../models/shared_responses/confirm_response.dart';

abstract class MyProductsRepo {
  Future<Either<Failure, int>> getUserSub(String id);

  Future<Either<Failure, ProductListResponse>> getMyProducts(int page);

  Future<Either<Failure, ProductListResponse>> getUserProducts(String productId, int page);

  Future<Either<Failure, ConfirmResponse>> deleteProduct({required String productId,required String reason} );

  Future<Either<Failure, ConfirmResponse>> renewProduct(int productId);

  Future<Either<Failure, NewProductDetailsModel>> detailsProducts(String productId);

  Future<Either<Failure, ProductListResponse>> getRecommended5(int productId);
}

class MyProductsImp implements MyProductsRepo {
  @override
  Future<Either<Failure, ProductListResponse>> getMyProducts(int page) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.myProductUrl,
      asObject: (e) => ProductListResponse.fromJson(e),
      method: DioMethod.get,
      page: page,
    );
  }

  @override
  Future<Either<Failure, ConfirmResponse>> deleteProduct({required String productId,required String reason}) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.deleteProduct,
      asObject: (e) => ConfirmResponse.fromJson(e),
      method: DioMethod.post,
      data: {
        "product_id": productId,
        "delete_reason": reason,
      },
    );
  }

  @override
  Future<Either<Failure, NewProductDetailsModel>> detailsProducts(String productId) async {
    return await handleResponse(
      endPoint: '${ApiConstantsV2.detailsProductUrl}/$productId',
      asObject: (e) => NewProductDetailsModel.fromJson(e),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, ProductListResponse>> getUserProducts(String productId, int page) async {
    return await handleResponse(
      endPoint: 'users/$productId/products',
      asObject: (e) => ProductListResponse.fromJson(e),
      method: DioMethod.get,
      page: page,
    );
  }

  @override
  Future<Either<Failure, ConfirmResponse>> renewProduct(int productId) async {
    return await handleResponse(
        endPoint: ApiConstantsV2.reNewProduct, asObject: (e) => ConfirmResponse.fromJson(e), method: DioMethod.post, data: {'product_id': productId});
  }

  @override
  Future<Either<Failure, ProductListResponse>> getRecommended5(int productId) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.productRecommended5(productId),
      asObject: (e) => ProductListResponse.fromJson(e),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, int>> getUserSub(String id) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.userSub(id),
      asObject: (e) => int.tryParse(e['data'].toString()) ?? 0,
      method: DioMethod.get,
    );
  }
}
