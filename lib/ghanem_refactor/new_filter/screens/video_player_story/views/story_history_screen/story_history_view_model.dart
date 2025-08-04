import 'package:easy_localization/easy_localization.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/repo/repo_story_video.dart';
import 'package:shop/modules/stories/data/models/story_mod.dart';
import 'package:shop/modules/stories/views/story_home/home_story.dart';
import 'package:shop/translations/locale_keys.g.dart';

class StoryHistoryViewModel {
  final Function() _refresh;

  StoryHistoryViewModel(this._refresh);

  final StoryVideoRepo _repo = StoryVideoImp();
  AllStoryVideoModel? allStoryVideoModel;

  bool _isBodyLoading = false;

  // ====================== data ======================
  bool get isBodyLoading => _isBodyLoading;

  List<AllStoryVideoResponseModel> get products => allStoryVideoModel?.data ?? [];

  int get totalProducts => allStoryVideoModel?.meta?.total ?? 0;

  int get lastPage => allStoryVideoModel?.meta?.lastPage ?? 0;

  int get currentPage => allStoryVideoModel?.meta?.currentPage ?? 0;

  bool isLastPage() => lastPage <= currentPage;

  // ======================

  void init() async {
    if (allStoryVideoModel == null) callApiFirstTime();
  }

  // ====================== taps ======================

  void onTapProduct(AllStoryVideoResponseModel storyItem) => navigateTo(widget: HomeStory(mod: OneStoryMod(story: storyItem.toOneStoryModel())));

  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  RefreshController get refreshController => _refreshController;

  void onRefresh() async {
    await _getAllHistoryStory(page: 1, onLoad: false);
    _refreshController.refreshCompleted();
  }

  void onLoading() async {
    if (!isLastPage()) {
      await _getAllHistoryStory(page: currentPage + 1, onLoad: true);
    } else {
      // await Future.delayed(const Duration(milliseconds: 2000));
      // ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
    }
    _refreshController.loadComplete();
  }

  void callApiFirstTime() async {
    _setBodyBusy(true);
    await _getAllHistoryStory(page: 1, onLoad: false);
    _setBodyBusy(false);
  }

  Future _getAllHistoryStory({int page = 1, bool onLoad = false}) async {
    (await _repo.allVideoStory(isHistoryStory: true, page: page)).fold(
      (l) => l.showToast(),
      (r) {
        if (!onLoad) allStoryVideoModel = r;
        if (onLoad) allStoryVideoModel?.data?.addAll(r.data ?? []);
        allStoryVideoModel?.meta = r.meta;
        _refresh();
      },
    );
  }

// ============= privet ==========
  void _setBodyBusy(bool busy) {
    _isBodyLoading = busy;
    _refresh();
  }
}
