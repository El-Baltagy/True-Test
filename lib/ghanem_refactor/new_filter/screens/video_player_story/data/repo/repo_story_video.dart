import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';

import '../../../../../../app/common/error_handler/failure.dart';
import '../../../../../../app/services/device_info.dart';
import '../../../../../../app/services/shared_methods.dart';
import '../../../../../../data/webservices/api_constants.dart';
import '../../../../data/models/defualt_response.dart';
import '../../../../data_source/api_constants_v2.dart';
import '../model/get_report_model.dart';
import '../model/my_product_without_story_model.dart';

abstract class StoryVideoRepo {


  Future<Either<Failure, AllStoryVideoModel>> allVideoStory({bool isHistoryStory = false,required int page});
  Future<Either<Failure, DefaultResponse>> seenVideoStory({required String id});
  Future<Either<Failure, DefaultResponse>> addVideoStory({required String productId, required File video,CancelToken? cancelToken});
  Future<Either<Failure, DefaultResponse>> deleteVideoStory({required String productId});

  Future<Either<Failure, MyProductWithoutStoryModel>> allProductNoStory(int page);


  Future<Either<Failure, DefaultResponse>> likeVideoStory({required String id});

  Future<Either<Failure, GetReportModel>> getReport();

  Future<Either<Failure, bool>> storeReport({required int clipId, required String status, String? notes});


}

class StoryVideoImp implements StoryVideoRepo {

  @override
  Future<Either<Failure, AllStoryVideoModel>> allVideoStory({bool isHistoryStory = false,required int page}) async {
    String? deviceId = await DeviceInfo.getDeviceId();
    print('deviceId deviceId deviceId $deviceId');
    print('isHistoryStory isHistoryStory isHistoryStory $isHistoryStory');
    print('isHistoryStory isHistoryStory isHistoryStory ${AppLocalStorage.token}');
    return await handleResponse(
      endPoint: isHistoryStory == false ?
      ApiConstants.recommendedStories: ApiConstants.historyStories(deviceId ?? ""),
      asObject: (e) {
        print('asObject asObject ${e.toString()}');
        return AllStoryVideoModel.fromJson(e);
      },
      query: isHistoryStory == true ? {"device_token": deviceId} : {},
      page: page,
      method: DioMethod.get,
       headers: {"device_token": deviceId},
    );
  }

  @override
  Future<Either<Failure, DefaultResponse>> seenVideoStory({required String id}) async {
    String? deviceId = await DeviceInfo.getDeviceId();
    print("....fuck");
    print({"device_token": deviceId,
    "api":ApiConstants.viewStory(id)
    });
    return await handleResponse(
      endPoint: ApiConstants.viewStory(id),
      asObject: (e) => DefaultResponse.fromJson(e),
      method: DioMethod.post,
      data: {"device_token": deviceId},
    );
  }

  @override
  Future<Either<Failure, MyProductWithoutStoryModel>> allProductNoStory(int page) async {
    // String? deviceId = await DeviceInfo.getDeviceId();
    return await handleResponse(
      endPoint: ApiConstants.allProductNoStory,
      asObject: (e) => MyProductWithoutStoryModel.fromJson(e),
      method: DioMethod.get,
      page: page
      // data: {"device_token": deviceId},
    );
  }

  @override
  Future<Either<Failure, DefaultResponse>> addVideoStory({required String productId, required File video,
  CancelToken? cancelToken}) async {
    String? deviceId = await DeviceInfo.getDeviceId();
    String? fileNamVideo = video.path.split('/').last;
    return await handleResponse(
      endPoint: ApiConstants.recommendedStories,
      cancelToken: cancelToken,
      asObject: (e) => DefaultResponse.fromJson(e),
      method: DioMethod.post,
      data: FormData.fromMap({"product_id": productId,"video":await MultipartFile.fromFile(video.path, filename: fileNamVideo)}),
    );
  }

  @override
  Future<Either<Failure, DefaultResponse>> deleteVideoStory({required String productId}) async {
    String? deviceId = await DeviceInfo.getDeviceId();
    return await handleResponse(
      endPoint: ApiConstants.deleteStories(productId),
      asObject: (e) => DefaultResponse.fromJson(e),
      method: DioMethod.delete,
    );
  }

  @override
  Future<Either<Failure, DefaultResponse>> likeVideoStory({required String id}) async {
    String? deviceId = await DeviceInfo.getDeviceId();
    print('deviceId $deviceId');
    return await handleResponse(
      endPoint: ApiConstants.likeStory(id),
      asObject: (e) => DefaultResponse.fromJson(e),
      method: DioMethod.post,
      data: {"device_token": deviceId},
      headers: {"device_token": deviceId},
    );
  }

  // @override
  // Future<Either<Failure, ClipDetailsResponse>> getOneClipDetails({required String id}) async {
  //   return await handleResponse(
  //     endPoint: ApiConstants.storyVideoClipsApi.getStoryDetails(id),
  //     asObject: (e) => ClipDetailsResponse.fromJson(e['data']),
  //     method: DioMethod.get,
  //   );
  // }

  //********************************************* report ********************************************************
  @override
  Future<Either<Failure, GetReportModel>> getReport() async {
    return await handleResponse(
      endPoint: ApiConstants.recommendedStories,
      asObject: (e) => GetReportModel.fromJson(e),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, bool>> storeReport({required int clipId, required String status, String? notes}) async {
    return await handleResponse(
        endPoint: ApiConstants.recommendedStories,
        asObject: (e) => e['success'] ?? false,
        method: DioMethod.post,
        data: {'video_clip_id': clipId, 'report_status': status, "notes": notes});
  }

}
