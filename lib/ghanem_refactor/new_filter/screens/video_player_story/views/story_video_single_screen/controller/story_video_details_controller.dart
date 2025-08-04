
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:video_player/video_player.dart';

import '../../../../../../../app/services/shared_methods.dart';
import '../../../../../../../app/utils/components.dart';
import '../../../../../../../app/utils/firebase_dynamic_link.dart';
import '../../../../../../../main.dart';
import '../../../data/cubit/story_cubit/story_cubit.dart';
import '../../../data/model/share_video_story_data_model.dart';
import '../../../widget/add_story_product.dart';
import '../../../widget/alert_delete_story.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_history_screen/story_history_view.dart';

class StoryVideoDetailsController extends ChangeNotifier{

  final Function() _refresh;

  StoryVideoDetailsController(this._refresh);

  AllStoryVideoResponseModel? allStoryVideoResponseModel;
  ShareVideoStoryDataModel? shareVideoStoryDataModel;

    VideoPlayerController? _player;
    bool isPlaying = false;
    bool sendSeenVideoLocal = false; // if see video before don't call send view api
    bool checkIfResendSeen = false;
    Duration? lastDurationBeforeHideVideo;

  // -------------------------- data --------------------------
  bool get isPlayerInit => _player?.value.isInitialized ?? false; // is the player initialized
  bool get isBuffering => _player?.value.isBuffering ?? false; // is the player isBuffering

  String get title => shareVideoStoryDataModel?.productName ?? ""; // get the title
  int get likeNumberView => shareVideoStoryDataModel?.storyLikeNumberViews ?? 10; // get the title
  String get numberViews => shareVideoStoryDataModel?.storyNumberViews ?? "10"; // get the title
  bool get isMeOwnerThisStory => loginResponse.isMe(shareVideoStoryDataModel?.userId);

  VideoPlayerController? get player => _player; // return the original player controller

  double get aspectRatio => _player?.value.aspectRatio ?? 1; // player specific aspect ratio
  bool get isMuted => _player?.value.volume == 0; // is player muted

  // bool get isPlayingVideo => _player?.value.isPlaying ?? false; // is the player playing
  bool get isCompleteVideo => _player?.value.isCompleted ?? false; // is the player playing




  User? get user => allStoryVideoResponseModel?.user;

  String? get userImg => allStoryVideoResponseModel?.user.getImg(allStoryVideoResponseModel?.user?.photo);

// -------------------------- taps --------------------------

  Future<void> initStoryDetails(String? videoPath,{bool autoPlay = true}) async {
    _player = VideoPlayerController.networkUrl(Uri.parse('$videoPath'));
    _player?.addListener(_listener); // add listener
    await _player?.initialize();
    onTapPlay(); // play the video
    print('initStoryDetails initStoryDetails $videoPath');
  }

  void onTapMuteOrUnMute() => _player?.setVolume(isMuted ? 1 : 0); // mute and un mute

  void onTapHistory() {
    _player?.pause();
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
    } else {
      navigateTo(context: navigatorKey.currentState!.context, widget: const StoryHistory());
    }
  }

  void onTapLikeStory() {
    print('shareVideoStoryDataModel?.storyIsLike ${shareVideoStoryDataModel?.storyIsLike}');
    if (loginResponse.isNotHaveToken) {
      _player?.pause();
      showDialogUMustLoginIfNotLogin();
    }else {
      print('shareVideoStoryDataModel?.storyIsLike ${shareVideoStoryDataModel?.storyIsLike}');
      if (shareVideoStoryDataModel?.storyIsLike == true) {
        shareVideoStoryDataModel?.storyIsLike = false;
        shareVideoStoryDataModel?.storyLikeNumberViews = shareVideoStoryDataModel!.storyLikeNumberViews! - 1;
      }else if (shareVideoStoryDataModel?.storyIsLike == false){
        shareVideoStoryDataModel?.storyIsLike = true;
        shareVideoStoryDataModel?.storyLikeNumberViews = shareVideoStoryDataModel!.storyLikeNumberViews! + 1;
      }

      print('allStoryVideoModel  allStoryVideoModel ${shareVideoStoryDataModel?.storyIsLike}');
      StoryCubit.get(navigatorKey.currentState!.context)
          .likeVideoStory(storyId: shareVideoStoryDataModel?.storyId ?? "",isHistoryStory: true);

    }
    notifyListeners();
  }


  onTapShare() async{
    _player?.pause();
    var firebaseDynamicLinkService = await FirebaseDynamicLinkService.
    shareVideoStory(storyDataModel: ShareVideoStoryDataModel(
        productId: shareVideoStoryDataModel?.productId,
        productName: shareVideoStoryDataModel?.productName,
        storyId: shareVideoStoryDataModel?.storyId,
        userId: shareVideoStoryDataModel?.userId,
        storyIsLike: shareVideoStoryDataModel?.storyIsLike,
        storyLikeNumberViews: shareVideoStoryDataModel?.storyLikeNumberViews,
        storyNumberViews: shareVideoStoryDataModel?.storyNumberViews,
        videoPath: shareVideoStoryDataModel?.videoPath
    ));
    await Share.share('${allStoryVideoResponseModel?.product?.name ?? ""} \n $firebaseDynamicLinkService');

  }

  void onTapPlayVideo() {
    print('onTapPlayVideo onTapPlayVideo $isPlaying');
    isPlaying = true;

    timePlayOrPauseVideo();
    if(player?.value.isPlaying == true){
      player?.pause();
    }else if(player?.value.isCompleted == true){
      player?.play();
    }else {
      player?.play();
    }
    notifyListeners();
  }

  void timePlayOrPauseVideo(){
    print('value Durationss');
    notifyListeners();
    Timer(const Duration(seconds: 1), () {
      print('value Durationss');
       isPlaying = false;
       notifyListeners();
    });
  }



  onTapBack({required bool? isShareStory}) {
    _player?.pause();
    if(Navigator.canPop(navigatorKey.currentState!.context)){
      if(isShareStory == true){
        navigateTo(widget: const AppLayout());
      } else {
         Navigator.pop(navigatorKey.currentState!.context);
      }
    }else {
      navigateAndFinish(widget: const AppLayout());
    }

    notifyListeners();
  }

  void sendSeenVideo() {
    StoryCubit.get(navigatorKey.currentState!.context).seenVideoStory(
        storyId: allStoryVideoResponseModel?.id.toString() ?? "${shareVideoStoryDataModel?.storyId.toString()}");
    notifyListeners();
  }

  Future onTapPlay() async {
    // send seen after play
    notifyListeners();
    ///.........
     sendSeenVideo();

    return await _player?.play();
  } // stop the player if play and play if stop

  void _listener() {
    notifyListeners();
    // check if user seen 1 sec to send view
    _checkIfUserSeen1Sec();

    // check if video finished
    if (_player?.value.position == _player?.value.duration) {
      if ((_player?.value.position.inMilliseconds ?? 0) == 0) return;
      _player?.pause();

      // onTapPause();
      // if (onFinish != null && !_dontCallOnFinish) onFinish!(controllerId);
      // Video has finished playing
    }
  }

  void _checkIfUserSeen1Sec() {
    // check if user seen 1 sec to send view
    if (!checkIfResendSeen) return;
    int diff = (_player?.value.position.inMilliseconds ?? 0) - (lastDurationBeforeHideVideo?.inMilliseconds ?? 0);
    if (diff >= 1000) {
      sendSeenVideo();
      checkIfResendSeen = false;
    }
  }

  void onTapAddStory() {
    _player?.pause();
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
    }else {

      navigateTo(widget: AddStoryScreen(
          title: allStoryVideoResponseModel?.product?.name  ,
          productId: allStoryVideoResponseModel?.product?.id.toString()  ));
    }

  }

  void onTapDeleteStory() {
    _player?.pause();
    print('_allStoryVideo ${shareVideoStoryDataModel?.storyId}');
    showDialog<void>(context: navigatorKey.currentState!.context,
      builder: (context) {
        return AlertDeleteStoryFabric(
          fabricStoryId: shareVideoStoryDataModel?.storyId ?? "",);
      },);

  }

  void onVideoHide() {
    checkIfResendSeen = true;
    lastDurationBeforeHideVideo = _player?.value.position;
    sendSeenVideoLocal = false;
  }

}