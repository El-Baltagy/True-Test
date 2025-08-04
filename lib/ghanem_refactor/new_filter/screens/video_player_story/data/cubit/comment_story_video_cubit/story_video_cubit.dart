import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../app/common/error_handler/failure.dart';
import '../../../../../../../app/shared/base_cubit/bse_cubit.dart';
import '../../../../../../../main.dart';
import '../../../../../data/models/defualt_response.dart';
import '../../../views/auto_scroll_story/auto_scroll_story_controller.dart';
import '../../model/all_story_video_model.dart';
import '../../repo/repo_story_video.dart';

enum StoryVideoApiTypes {allStory,addStory,deleteStory,viewStory,commentsCount}

class StoryVideoCubit extends BaseCubit<StoryVideoApiTypes> {
  StoryVideoCubit() : super(StoryVideoApiTypes.allStory);
  final StoryVideoRepo storyVideoRepo = StoryVideoImp();

  static StoryVideoCubit get([context]) => BlocProvider.of(context ?? navigatorKey.currentContext);
    AutoScrollStoryController? controllerVideo ;
initFun(List<AllStoryVideoResponseModel> allStoryVideo,void Function()    refresh){
  controllerVideo= AutoScrollStoryController(allStoryVideo  , initIndex: 0);
  Future.delayed(Duration(
    milliseconds: 250
  ),() {
    refresh();
  },);

}


  /// get details of a doctor
  AllStoryVideoModel? allStoryVideoModels;
  DefaultResponse? defaultResponse;

  List<AllStoryVideoResponseModel> get allStoryVideoModel => allStoryVideoModels?.data ?? [];

  Future allVideoStory({required PaginationMethod paginationMethod,isHistoryStory = false,
    required Function(AllStoryVideoModel) onRefreshSuccess,required Function(AllStoryVideoModel) onLoadMoreSuccess,
    Function(Failure)? onFailure}) async {
    await fastPagination<AllStoryVideoModel>(
      type: StoryVideoApiTypes.allStory,
      fun: (int page) => storyVideoRepo.allVideoStory(page: page,isHistoryStory: isHistoryStory),
      onRefreshSuccess: onRefreshSuccess,
      onFailure: onFailure,
      onLoadMoreSuccess: onLoadMoreSuccess,
      toMeta: (r) => r.meta,
      paginationMethod: paginationMethod,
    );
  }

  // // add story video
  // Future<Either<Failure, DefaultResponse>> addVideoStory({required String productId,required String video}) async {
  //   return await fastFire(
  //       type: StoryVideoApiTypes.addStory,
  //       fun: () => storyVideoRepo.addVideoStory(productId: productId,video: video),
  //       onSuccess: (l) => defaultResponse = l);
  // }
  //
  // // add story video
  // Future<Either<Failure, DefaultResponse>> deleteVideoStory({required String productId}) async {
  //   return await fastFire(
  //       type: StoryVideoApiTypes.deleteStory,
  //       fun: () => storyVideoRepo.deleteVideoStory(productId: productId),
  //       onSuccess: (l) => defaultResponse = l);
  // }
  //
  // // add story video
  // Future<Either<Failure, DefaultResponse>> seenVideoStory({required String productId}) async {
  //   return await fastFire(
  //       type: StoryVideoApiTypes.addStory,
  //       fun: () => storyVideoRepo.seenVideoStory(id: productId),
  //       onSuccess: (l) => defaultResponse = l);
  // }

}
