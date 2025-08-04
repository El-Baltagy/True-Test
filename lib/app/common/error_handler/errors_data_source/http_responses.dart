// not called in ErrorHandler
import '../failure.dart';
import '../res/error_source.dart';

enum HttpErrors { authError }

extension DataSourceExtension on HttpErrors {
  Failure getFailure() {
    switch (this) {
      case HttpErrors.authError:
        return Failure(ErrorCodes.authError, ErrorMessages.authError, TypeMsg.error);
    }
  }
}
