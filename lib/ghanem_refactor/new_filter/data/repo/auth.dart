import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/services/typdef.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/auth/user_info.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/requests/update_profile.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/confirm_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class AuthRepo {
  Future<Either<Failure, ConfirmResponse>> deleteAccount(String email);

  Future<Either<Failure, UserInfoResponse>> getUserInfo();

  Future<Either<Failure, ConfirmResponse>> updateUserInfo(UpdateProfileRequest data);
}

class AuthImp implements AuthRepo {
  @override
  Future<Either<Failure, ConfirmResponse>> deleteAccount(String email) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.deleteAccount,
      asObject: (e) => ConfirmResponse.fromJson(e),
      method: DioMethod.post,
      data: {"email": email},
    );
  }

  @override
  Future<Either<Failure, UserInfoResponse>> getUserInfo() async {
    return await handleResponse(
      endPoint: ApiConstantsV2.userInfo,
      asObject: (e) => UserInfoResponse.fromJson(e),
      method: DioMethod.post,
    );
  }

  @override
  Future<Either<Failure, ConfirmResponse>> updateUserInfo(UpdateProfileRequest data) async {
    MapRequest req = await data.toRequest();
    print(req);
    req.removeWhere((key, value) => value == null);
    return await handleResponse(
      endPoint: ApiConstantsV2.updateUserInfo,
      asObject: (e) => ConfirmResponse.fromJson(e),
      method: DioMethod.post,
      data: FormData.fromMap(req),
    );
  }
}
