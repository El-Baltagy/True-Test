import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/device_info.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';
import 'package:shop/modules/stories/data/responses/all_stories_response.dart';

abstract class StoryRepo {
  Future<Either<Failure, AllStories>> getHistoryStories({required int page,required String deviceId});

  Future<Either<Failure, AllStories>> getRecommendedStories({required int page, required String deviceId});

  Future<Either<Failure, bool>> sendViewStory({required int storyId});
}

class StoryImp implements StoryRepo {
  @override
  Future<Either<Failure, AllStories>> getHistoryStories({required int page,required String deviceId}) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.historyStories,
      asObject: (e) => AllStories.fromJson(e),
      method: DioMethod.get,
      page: page,
    );
  }

  @override
  Future<Either<Failure, AllStories>> getRecommendedStories({required int page,required String deviceId}) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.recommendedStories,
      asObject: (e) => AllStories.fromJson(e),
      method: DioMethod.get,
      headers: {"device_token":deviceId},
      page: page,
    );
  }

  @override
  Future<Either<Failure, bool>> sendViewStory({required int storyId}) async {
    String? deviceId = await DeviceInfo.getDeviceId();
    return await handleResponse(
      endPoint: ApiConstantsV2.viewStory(storyId),
      asObject: (e) => true,
      method: DioMethod.post,
      data: {"device_token": deviceId},
    );
  }
}
