import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/services/device_info.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/modules/stories/data/models/one_story_model.dart';
import 'package:shop/modules/stories/data/models/story_mod.dart';
import 'package:shop/modules/stories/data/responses/all_stories_response.dart';
import 'package:shop/modules/stories/data/story_repo.dart';
import 'package:shop/modules/stories/widgets/one_story_widget.dart';
import 'package:shop/translations/locale_keys.g.dart';

class HomeStoryViewModel {
  final StoryMod mod;

  final Function() _refresh;

  HomeStoryViewModel(this._refresh, this.mod);

// ============= vars ==========
  int currentIndex = 0;
  AllStories? _historyResponse;
  final StoryRepo _repo = StoryImp();

// ============= init ==========
  void init() {
    if (mod.type.isApi() && _historyResponse == null) _callApiFirstTime();
    if (mod.type.isSingle()) allDataControllers = [_toController((mod as OneStoryMod).story.urlVideo, -1)];
  }

// ============= data ==========
  late List<OneStoryFullScreenController> allDataControllers;
  late List<OneStoryModel> allDataModel;

  bool isBodyLoading = false;

  bool get isCurrentStoryInit {
    print("_isCurrentStoryInit $_isCurrentStoryInit");
    return _isCurrentStoryInit;
  }

  bool get _isCurrentStoryInit {
    if (currentIndex >= (allDataControllers.length)) return false;
    return allDataControllers[currentIndex].isInit;
  }

  OneStoryModel? get currentStory {
    if (currentIndex >= (allDataControllers.length)) return null;
    return allDataModel[currentIndex];
  }

  PageController buttonCarouselController = PageController();

// ============= taps ==========
  void onTapDelete(){
      print("onTapDelete"); // todo implement
  }
  void onFinishVideo() {
    if (currentIndex + 1 < allDataControllers.length) {
      buttonCarouselController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.linear);
    }
  }

  void onChangeIndexPage(int index) {
    currentIndex = index;
    print("_currentIndex $currentIndex");
    _refresh();
  }

  void onTapProduct() {
    if (currentStory?.productId == null) return;
    navigateReplaceTo(widget: ProductDetailsScreenV2(productId: currentStory!.productId.toString()));
  }

  void onTapBack(context) => Navigator.of(context).pop();



  void onFinishInit(int id) {
    print("onFinishInit id : $id");
    if (false) _repo.sendViewStory(storyId: id); // todo send seen
    _refresh();
  }

  void closeAll() {
    for (var element in allDataControllers) {
      element.destroyForEver();
    }
  }

  // ===================================
  // ============= pagination ==========
  // ===================================

  final RefreshController refreshController = RefreshController();

  void onRefresh() async {
    await _getAllData(page: 1, onLoad: false);
    refreshController.refreshCompleted();
  }

  bool _onLoading = false;
  bool noMoreData = false;

  void onLoading({bool back = false}) async {
    print("Future.delayed 1");

    if (_onLoading) return;
    _onLoading = true;
    final int currentPage = _historyResponse?.meta?.currentPage ?? 0;
    final int lastPage = _historyResponse?.meta?.lastPage ?? 0;
    if (currentPage <= lastPage) {
      await _getAllData(page: currentPage + 1, onLoad: true);
    } else {
      await Future.delayed(const Duration(milliseconds: 500));
      noMoreData = true;
      // ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
      await Future.delayed(const Duration(milliseconds:500));
      print("Future.delayed");
      if(back) buttonCarouselController.previousPage(duration: const Duration(milliseconds: 0), curve: Curves.bounceIn);
    }
    refreshController.loadComplete();
    _onLoading = false;
  }

  void _callApiFirstTime() async {
    _setBodyBusy(true);
    await _getAllData(page: 1, onLoad: false);
    _setBodyBusy(false);
  }

  Future _getAllData({int page = 1, bool onLoad = true}) async {
    String? deviceId = await DeviceInfo.getDeviceId(); // todo check for null
    (await _repo.getRecommendedStories(deviceId: deviceId ?? '', page: page)).fold(
          (l) => l.showToast(),
          (r) {
        if (!onLoad) {
          _historyResponse = r;
          allDataModel = r.data?.map((e) => e.toOneStoryModel()).toList() ?? [];
          allDataControllers = r.data?.map((e) => _toController(e.videoPath, e.id ?? -1)).toList() ?? [];
        }
        if (onLoad) {
          _historyResponse?.data?.addAll(r.data ?? []);
          _historyResponse?.meta?.currentPage = r.meta?.currentPage;
          allDataModel.addAll(r.data?.map((e) => e.toOneStoryModel()) ?? []);
          allDataControllers.addAll(r.data?.map((e) => _toController(e.videoPath, e.id ?? -1)) ?? []);
        }
        _refresh();
      },
    );
  }

// ============= privet ==========

  void _setBodyBusy(bool busy) {
    isBodyLoading = busy;
    _refresh();
  }


  OneStoryFullScreenController _toController(String? url, int id) =>
      OneStoryFullScreenController(url: url ?? '', id: id, onFinish: onFinishVideo, onFinishInit: onFinishInit);



}
