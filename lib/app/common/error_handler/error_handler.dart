import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shop/translations/locale_keys.g.dart';

import 'errors_data_source/dio_error.dart';
import 'failure.dart';
import 'errors_data_source/json_error.dart';
import 'errors_data_source/other_errors.dart';

class ErrorHandlerCustom implements Exception {
  late Failure failure;

  ErrorHandlerCustom.handle(dynamic error) {
    // dio error so its an error from response of the API or from dio itself
    if (error is DioException) {
      failure = handleError(error);
    }
    // json error parser
    if (error is FormatException) {
      failure = handleJsonError(error);
    }
    // other errors
    else if (error is DataSourceOtherError) {
      failure = handleOtherError(error);
    }
    // default error
    else {
      // failure = Failure(-1, error.toString(),TypeMsg.error);
      failure = Failure(-1, LocaleKeys.somethingWentWrong.tr(),TypeMsg.error);
    }
  }
}

