import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/services/typdef.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/saved_search/notfy_change.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/saved_search/save_history.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/confirm_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class SavedSearchRepo {
  Future<Either<Failure, ConfirmResponse>> saveSearch(MapRequest data);

  Future<Either<Failure, NotifySavedSearchResponse>> toggleNotify({required int id, required int status});

  Future<Either<Failure, SavedHistory>> getHistory();

  Future<Either<Failure, ConfirmResponse>> deleteFilter(int id);
}

class SavedSearchImp implements SavedSearchRepo {
  @override
  Future<Either<Failure, SavedHistory>> getHistory() async {
    return await handleResponse(
      endPoint: ApiConstantsV2.searchHistory,
      asObject: (e) => SavedHistory.fromJson(e),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, ConfirmResponse>> saveSearch(MapRequest data) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.addSearch,
      asObject: (e) => ConfirmResponse.fromJson(e),
      method: DioMethod.post,
      data:  FormData.fromMap(data) ,
    );
  }

  @override
  Future<Either<Failure, NotifySavedSearchResponse>> toggleNotify({required int id, required int status}) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.enableNotify(id),
      asObject: (e) => NotifySavedSearchResponse.fromJson(e),
      method: DioMethod.post,
      data: {"status": status},
    );
  }

  @override
  Future<Either<Failure, ConfirmResponse>> deleteFilter(int id) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.deleteFilter(id),
      asObject: (e) => ConfirmResponse.fromJson(e),
      method: DioMethod.delete,
    );
  }
}
