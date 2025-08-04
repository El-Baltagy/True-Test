import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/notifications/notifcations.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/notifications/notify_count.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/confirm_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class NotificationsRepo {
  Future<Either<Failure, NotificationResponse>> getAllNotify(int page);

  Future<Either<Failure, NotificationCount>> getNotifyCount();

  Future<Either<Failure, ConfirmResponse>> unRead(int id);
}

class NotificationsImp implements NotificationsRepo {
  @override
  Future<Either<Failure, NotificationResponse>> getAllNotify(int page) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.notifications,
      asObject: (e) => NotificationResponse.fromJson(e),
      method: DioMethod.get,
      page: page,
    );
  }

  @override
  Future<Either<Failure, NotificationCount>> getNotifyCount() async {
    return await handleResponse(
      endPoint: ApiConstantsV2.notificationsCount,
      asObject: (e) => NotificationCount.fromJson(e),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, ConfirmResponse>> unRead(int id) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.unreadNotifications,
      asObject: (e) => ConfirmResponse.fromJson(e),
      method: DioMethod.post,
      data: {"id": id},
    );
  }
}
