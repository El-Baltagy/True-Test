import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/services/typdef.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class SearchRepo {
  Future<Either<Failure, ProductListResponse>> getSearchResult({required SearchRequest data, int page = 1});
}

class SearchImp implements SearchRepo {
  @override
  Future<Either<Failure, ProductListResponse>> getSearchResult({required SearchRequest data, int page = 1}) async {
    return await handleResponse(
        endPoint: ApiConstantsV2.searchUser,
        asObject: (e) => ProductListResponse.fromJson(e),
        method: DioMethod.post,
        page: page,
        data: data.toRequest());
  }
}

class SearchRequest {
  String? key;
  String? categoryId;
  double? late;
  double? long;
  double? distance;

  SearchRequest({this.key, this.categoryId, this.late, this.long, this.distance});

  void clearButKeepCategoryId() {
    key = null;
    // categoryId = null;
    late = null;
    long = null;
    distance = null;
  }

  LatLng? getInitialLocation() {
    if (late != null && long != null) return LatLng(late!, long!);
    return null;
  }

  MapRequest toRequest() => {
        "name": key ?? '',
        "category_id": categoryId ?? 'all',
        if (long != null) "longitude": long,
        if (late != null) "latitude": late,
        if (distance != null) "distance": distance,
      };
}
