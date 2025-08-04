import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/services/typdef.dart';
import 'package:shop/modules/add_edit_filter/data/models/edit_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/confirm_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

import 'model.dart';

abstract class ProductControlRepo {
  Future<Either<Failure, ProductListResponse>> filter(MapRequest data, int page); //todo

  Future<Either<Failure, PaymentModel>> addProduct(MapRequest data); //todo

  Future<Either<Failure, EditResponse>> editProduct(MapRequest data); //todo
}

class ProductControlImp implements ProductControlRepo {
  @override
  Future<Either<Failure, PaymentModel>> addProduct(MapRequest data) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.addProduct,
      data: FormData.fromMap(data),
      method: DioMethod.post,
      asObject: (Map<String, dynamic> map) => PaymentModel.fromJson(map),
    );
  }

  @override
  Future<Either<Failure, EditResponse>> editProduct(MapRequest data) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.editProduct,
      data: FormData.fromMap(data),
      method: DioMethod.post,
      asObject: (Map<String, dynamic> map) => EditResponse.fromJson(map),
    );
  }

  @override
  Future<Either<Failure, ProductListResponse>> filter(MapRequest data, int page) async {

    return await handleResponse(
      endPoint: ApiConstantsV2.filter,
      page: page,
      query: data,
      // data: FormData.fromMap(data),
      method: DioMethod.get,
      asObject: (Map<String, dynamic> map) {
        // print('response map is');
        // print(map);
        return ProductListResponse.fromJson(map);
      },
    );
  }
}
