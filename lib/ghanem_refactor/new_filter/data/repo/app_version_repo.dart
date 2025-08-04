import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

import '../models/shared_model/shared_model.dart';

abstract class AppVersionRepo {
  Future<Either<Failure, SharedVM>> getAppVersion({String? type});

   

}

class AppVersionRepoImp implements AppVersionRepo {
 

  @override
  Future<Either<Failure, SharedVM>> getAppVersion({String? type}) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.mobileVersion,
      asObject: (e) => SharedVM.fromJson(e),
      method: DioMethod.post,
      query:  {"type" : type}

    );
  }
}
