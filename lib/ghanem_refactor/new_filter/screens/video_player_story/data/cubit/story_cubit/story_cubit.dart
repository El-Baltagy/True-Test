import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shop/app/shared/base_cubit/bse_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/stories/data/story_repo.dart';

import '../../../../../../../app/services/ui_services/toast_manager/tost_manager.dart';
import '../../../../../../../app/shared/model/base_pagination_response.dart';
import '../../../../../../../translations/locale_keys.g.dart';
import '../../../../../data/models/defualt_response.dart';
import '../../model/my_product_without_story_model.dart';
import '../../repo/repo_story_video.dart';

part 'story_state.dart';

class StoryCubit extends Cubit<StoryState> {
  StoryCubit() : super(StoryInitial());

  static StoryCubit get(BuildContext context, {bool listen = false}) => BlocProvider.of(context, listen: listen);

  final StoryVideoRepo _repo = StoryVideoImp();
  int selectedVideoIndex = 0;

  refresh() {
    emit(StoryInitial());
  }

  DefaultResponse? defaultResponse;
  MyProductWithoutStoryModel? myProductWithoutStoryModel;
  List<MyProductWithoutStoryResponseModel>? myProductWithoutStoryResponseListModel;

  bool isUploadVideoStory = false;

    CancelToken? cancelToken;
  /// add Video Story
  Future<void> addVideoStory({
    required String productId,
    required File video,
  }) async {
    emit(AddStoryLoadingState());
    isUploadVideoStory = true;
    cancelToken = CancelToken();
    final res = await _repo.addVideoStory(productId: productId, video: video,cancelToken: cancelToken);
    res.fold(
      (l) {
        isUploadVideoStory = false;
        ToastManager.handelFailure(l);
        print('handelFailure handelFailure ${l.message}');
        emit(AddStoryErrorState());
      },
      (r) {
        defaultResponse = r;
        isUploadVideoStory = false;
        print('handelFailure handelFailure ${r.message}');
        refreshAllStoryAndMyProductStory();
        emit(AddStorySuccessfullyState(defaultResponse));
      },
    );
  }



  void cancelAddStoryUpload() {
    // لو في عملية Upload شغالة تقدر تعملها cancel هنا
    emit(StoryInitial()); // يرجع الحالة للوضع الطبيعي مثلاً
  }

  /// delete Video Story
  Future<void> deleteVideoStory({
    required String productId,
  }) async {
    emit(DeleteStoryLoadingState());
    final res = await _repo.deleteVideoStory(productId: productId);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        print('DeleteStorySuccessfullyState handelFailure ${l.message}');
        emit(DeleteStoryErrorState());
      },
      (r) {
        defaultResponse = r;
        print('DeleteStorySuccessfullyState ${defaultResponse?.message}');
        refreshAllStoryAndMyProductStory();
        emit(DeleteStorySuccessfullyState(defaultResponse));
      },
    );
  }

  void refreshAllStoryAndMyProductStory() {
      refreshAllStory(true);
      refreshAllStory(false);
      StoryCubit.get(navigatorKey.currentState!.context).myProductWithoutStoryResponseListModel = null;
  }

  void refreshAllStory(bool isHistoryStory) {
    StoryVideoCubit.get().allVideoStory(
    isHistoryStory: isHistoryStory,
    paginationMethod: PaginationMethod.refresh,
    onRefreshSuccess: (allStoryVideoModel) {
      print('allStoryVideoModel  allStoryVideoModel ${allStoryVideoModel.data?.length}');
    },
    onLoadMoreSuccess: (p0) {},
        );
  }

  /// seen Video Story
  Future<void> seenVideoStory({
    required String storyId,
  }) async {
    emit(AddStoryLoadingState());
    final res = await _repo.seenVideoStory(id: storyId);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(AddStoryErrorState());
      },
      (r) {
        defaultResponse = r;
        print('seenVideoStory seenVideoStory ${defaultResponse?.message}');
        emit(SeenStoryState( ));
      },
    );
  }

  /// seen Video Story
  Future<void> allProductNoStory({required int page, bool onLoad = false}
      ) async {
    emit(ProductStoryLoadingState());
    final res = await _repo.allProductNoStory(page);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(ProductStoryErrorState());
      },
      (r) {
        myProductWithoutStoryResponseListModel = r.data ?? [];

        if (!onLoad) {
          myProductWithoutStoryResponseListModel = r.data ?? [];
        } else {
          // if(r.data?.isEmpty??true)ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
          myProductWithoutStoryResponseListModel?.addAll(r.data ?? []);
          print('myProducts myProducts ${myProductWithoutStoryResponseListModel?.length}');
        }

        emit(ProductStorySuccessfullyState(myProductWithoutStoryResponseListModel));
      },
    );
  }

  /// seen Video Story
  Future<void> likeVideoStory({
    required bool isHistoryStory,
    // AllStoryVideoResponseModel? allStoryVideoResponseModel,
    required String? storyId,
  }) async {
    emit(AddStoryLoadingState());
    final res = await _repo.likeVideoStory(id: storyId ?? "");
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(AddStoryErrorState());
      },
      (r) {
        defaultResponse = r;

        StoryVideoCubit.get().allVideoStory(
          isHistoryStory: isHistoryStory,
          paginationMethod: PaginationMethod.refresh,
          onRefreshSuccess: (allStoryVideoModel) {
            print('allStoryVideoModel  allStoryVideoModel ${allStoryVideoModel.data?.length}');
            print('allStoryVideoModel  allStoryVideoModel ${allStoryVideoModel.data?[0].isLikeVideo}');
          },
          onLoadMoreSuccess: (p0) {},
        );
        print('seenVideoStory seenVideoStory ${defaultResponse?.message}');
        emit(AddStorySuccessfullyState(defaultResponse));
      },
    );
  }
}
