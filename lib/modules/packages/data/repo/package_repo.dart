
import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../app/common/error_handler/failure.dart';
import '../../../../app/services/shared_methods.dart';
import '../../../../data/webservices/api_constants.dart';
import '../../../../ghanem_refactor/new_filter/data_source/api_constants_v2.dart';
import '../models/coin_package_response.dart';
import '../models/payment_hash.dart';

abstract class PackageRepo {
  Future<Either<Failure, AllPackagesModel>> getPackages();
  Future<Either<Failure, bool>> finishGooglePay({required String serverHash, required String googleToken});
  Future<Either<Failure, PaymentHashResponse>> generatePaymentReference({required int packageId});
}


class PackageImp implements PackageRepo {
  @override
  Future<Either<Failure, AllPackagesModel>> getPackages() async {
    return await handleResponse(
      endPoint: ApiConstantsV2.packagePayment,
      asObject: (v) => AllPackagesModel.fromJson(v),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, bool>> finishGooglePay({required String serverHash, required String googleToken}) async {
    String tokenKey = Platform.isAndroid ? "google_token" : "apple_token";
    print("_onGooglePurchaseDone finishGooglePay $tokenKey");
    print("_onGooglePurchaseDone finishGooglePay $serverHash");
    print("_onGooglePurchaseDone finishGooglePay $googleToken");
    return await handleResponse(
      endPoint: ApiConstantsV2.finishGooglePay,
      asObject: (e) => e["success"],
      method: DioMethod.post,
      data: {"random_code": serverHash,
        // tokenKey: googleToken
      },
    );
  }

  @override
  Future<Either<Failure, PaymentHashResponse>> generatePaymentReference({required int packageId}) async {
    return await handleResponse(
        endPoint: ApiConstantsV2.paymentReference,
        asObject: (e) => PaymentHashResponse.fromJson(e),
        method: DioMethod.post,
        data: {"coin_package_id": packageId.toString()});
  }


}