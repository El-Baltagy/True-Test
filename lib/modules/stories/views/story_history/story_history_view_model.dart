// import 'package:easy_localization/easy_localization.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';
// import 'package:shop/app/services/device_info.dart';
// import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
// import 'package:shop/app/utils/components.dart';
// import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
// import 'package:shop/modules/stories/data/models/story_mod.dart';
// import 'package:shop/modules/stories/data/responses/all_stories_response.dart';
// import 'package:shop/modules/stories/data/story_repo.dart';
// import 'package:shop/modules/stories/views/story_home/home_story.dart';
// import 'package:shop/translations/locale_keys.g.dart';
//
// class StoryHistoryViewModel {
//   final Function() _refresh;
//
//   StoryHistoryViewModel(this._refresh);
//
//   final StoryRepo _repo = StoryImp();
//   AllStoryVideoModel? _allStoryVideoModel;
//
//   bool _isBodyLoading = false;
//
//   // ====================== data ======================
//   bool get isBodyLoading => _isBodyLoading;
//
//   List<AllStoryVideoResponseModel> get products => _allStoryVideoModel?.data ?? [];
//
//   int get totalProducts => _allStoryVideoModel?.meta?.total ?? 0;
//
//   // ======================
//
//   void init() async {
//     if (_allStoryVideoModel == null) _callApiFirstTime();
//   }
//
//   // ====================== taps ======================
//
//   void onTapProduct(StoryItemResponse storyItem) => navigateTo(widget: HomeStory(mod: OneStoryMod(story: storyItem.toOneStoryModel())));
//
//   final RefreshController _refreshController = RefreshController(initialRefresh: false);
//
//   RefreshController get refreshController => _refreshController;
//
//   void onRefresh() async {
//     await _getAllData(page: 1, onLoad: false);
//     _refreshController.refreshCompleted();
//   }
//
//   void onLoading() async {
//     final int currentPage = _allStoryVideoModel?.meta?.currentPage ?? 0;
//     final int lastPage = _allStoryVideoModel?.meta?.lastPage ?? 0;
//     if (currentPage <= lastPage) {
//       await _getAllData(page: currentPage + 1, onLoad: true);
//     } else {
//       await Future.delayed(const Duration(milliseconds: 2000));
//       ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
//     }
//     _refreshController.loadComplete();
//   }
//
//   void _callApiFirstTime() async {
//     _setBodyBusy(true);
//     await _getAllData(page: 1, onLoad: false);
//     _setBodyBusy(false);
//   }
//
//   Future _getAllData({int page = 1, bool onLoad = true}) async {
//     String? deviceId = await DeviceInfo.getDeviceId(); // todo check for null
//     (await _repo.getHistoryStories(deviceId: deviceId ?? '', page: page)).fold(
//       (l) => l.showToast(),
//       (r) {
//         if (!onLoad) _allStoryVideoModel = r;
//         if (onLoad) _allStoryVideoModel?.data?.addAll(r.data ?? []);
//         _allStoryVideoModel?.meta?.currentPage = r.meta?.currentPage;
//         _refresh();
//       },
//     );
//   }
//
// // ============= privet ==========
//   void _setBodyBusy(bool busy) {
//     _isBodyLoading = busy;
//     _refresh();
//   }
// }
