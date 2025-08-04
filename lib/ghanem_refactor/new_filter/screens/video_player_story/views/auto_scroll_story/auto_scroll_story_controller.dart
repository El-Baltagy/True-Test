import 'package:flutter/material.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';

import '../../video_player_controller.dart';

class AutoScrollStoryController extends ChangeNotifier {
  final int initIndex;
  final List<AllStoryVideoResponseModel> storyVideo;

  AutoScrollStoryController(this.storyVideo,{required this.initIndex});

// ============= vars ==========
  bool _isCallInit = false;
  List<VideoStoryPlayerController> clipsControllers = [];
  final int _totalWillKeep = 10; // only [this] will be used any other controller will be destroyed

// ============= init ==========
  void init() {
    print("from init initIndex : $initIndex");
    print("from init initIndex : $currentIndex");
    print("clipStoryVideo clipStoryVideo : ${clipsControllers.length}");
    print("clipStoryVideo clipStoryVideo : ${storyVideo.length}");
    print("clipStoryVideo clipStoryVideo : ${storyVideo.isEmpty}");

    if (_isCallInit) return;
    _isCallInit = true;

    // if(_storyVideo.isEmpty) return;
    clipsControllers = storyVideo.map((e) => VideoStoryPlayerController(e)).toList();

    clipsControllers[currentIndex].init();
    _initNextPlayerIfExist();
    _initPrevPlayerIfExist();
  }

// ============= data ==========
  late int currentIndex = initIndex;

  List<VideoStoryPlayerController> get storiesControllers => clipsControllers;

  late PageController pageController = PageController(initialPage: initIndex);



// ============= taps ==========

  // void onTapPause() => clipsControllers[currentIndex].onTapPause();
  // void onTapPlay() => clipsControllers[currentIndex].onTapPlay();





  void onChangeIndexPage(int index) {
    print("onChangeIndexPage $index");
    clipsControllers[currentIndex].onTapPause(); // stop the last story
    currentIndex = index;
    _initNextPlayerIfExist();
    _destroyAllButKeepOnly(_totalWillKeep);
    if (!clipsControllers[currentIndex].isPlayerInit) clipsControllers[currentIndex].init(); // init current player and
    if (clipsControllers[currentIndex].isPlayerInit) clipsControllers[currentIndex].onTapPlay(); // play current player if init
  }

  // -------------------------- privet --------------------------

  void _destroyAllButKeepOnly(int countToKeep) {
    int halfWillKeep = (countToKeep / 2).truncate();

    int min = currentIndex - halfWillKeep;
    int max = currentIndex + halfWillKeep;
    for (int i = 0; i < clipsControllers.length; i++) {
      bool willKeep = (i >= min && i <= max);
      if (willKeep) continue; // if willKeep don't do anything

      clipsControllers[i].disposeOnlyPlayer();
      // int? clipID = _clipsControllers[i].clipId ;
      //
      // int clipIndex = _clips.indexWhere((e) => e.id == clipID);
      // if(clipIndex == -1) continue;
      // ClipDetailsResponse clip = _clips[clipIndex];
      //  VideoPlayerClipController(clip, showHistory: showHistory, onFinish: onTapNotLeft);
    }
  }


  void _initNextPlayerIfExist() {
    if (currentIndex + 1 < clipsControllers.length && !clipsControllers[currentIndex + 1].isPlayerInit) {
      clipsControllers[currentIndex + 1].init(autoPlay: false); // init new player and do not play it
    }
  }

  void _initPrevPlayerIfExist() {
    print("currentIndex - 1 ${currentIndex - 1}");
    if (currentIndex - 1 > 0 && !clipsControllers[currentIndex - 1].isPlayerInit) {
      clipsControllers[currentIndex - 1].init(autoPlay: false); // init new player and do not play it
    }
  }

  // =============================================================
  // =========================| dispose |=========================
  // =============================================================

  void closeAll() {
    for (var element in clipsControllers) {
      element.dispose();
    }
  }

  @override
  void dispose() {
    print("dispose");
    closeAll();
    super.dispose();
  }


}
