import 'dart:io';
 import 'package:dartz/dartz.dart';

import '../../../../app/common/error_handler/failure.dart';
import '../../../../app/services/shared_methods.dart';
import '../../../../data/models/packages.dart';
import '../../../../data/webservices/api_constants.dart';
import '../../../packages/data/models/payment_hash.dart';

abstract class CoinsRepo {

  Future<Either<Failure, AllPackages>> getPackages();

   Future<Either<Failure, PaymentHashResponse>> generatePaymentReference({required int packageId,
     required String productID,
     required String paymentProductType});

  Future<Either<Failure, bool>> finishPayment({required String paymentRefrence });
}

class CoinsImp implements CoinsRepo {
  static CoinsImp? _instance;

  CoinsImp._();

  static CoinsImp getInstance()=>_instance ??= CoinsImp._();
  @override
  Future<Either<Failure, AllPackages>> getPackages() async {
    return await handleResponse(
      endPoint: ApiConstants.coinPackages,
      asObject: (e) => AllPackages.fromJson(e),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, PaymentHashResponse>> generatePaymentReference({required int packageId,
  required String productID,
    required String paymentProductType
  }) async {

    return await handleResponse(
        endPoint: ApiConstants.paymentReference,
        asObject: (e) => PaymentHashResponse.fromJson(e),
        method: DioMethod.post,
        data: {
          "coin_package_id": packageId.toString(),
          "action_id":productID,
          "action_type":paymentProductType
        });
  }


  @override
  Future<Either<Failure, bool>> finishPayment({required String paymentRefrence }) async {
    return await handleResponse(
      endPoint: ApiConstants.isPaymentFinishedSuccess,
      asObject: (e) => e["success"],
      method: DioMethod.post,
      data: {"random_code": paymentRefrence},
    );
  }

}
