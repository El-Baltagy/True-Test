import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/core/dates_and_duration.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/share_video_story_data_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_history_screen/story_history_view.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/widget/add_story_product.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/widget/alert_delete_story.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../../../../app/helpers/custom_toast.dart';
import '../../../../app/utils/firebase_dynamic_link.dart';
import '../../../../main.dart';
import '../../../../modules/app_layout/views/app_layout.dart';
import '../../../../modules/stories/views/story_history/story_history_view.dart';
import '../../../../translations/locale_keys.g.dart';
import '../comment_views/views/comments_view.dart';
import 'core/convert_numbers_to_short.dart';
import 'data/cubit/story_cubit/story_cubit.dart';

class VideoStoryPlayerController extends ChangeNotifier {
  final AllStoryVideoResponseModel allStoryVideo;
  int controllerId = Random().nextInt(999999);
  final Function(int id)? onFinish;

  VideoStoryPlayerController(this.allStoryVideo,{this.onFinish});

  // -------------------------- vars --------------------------
  VideoPlayerController? _player;
  final StoryVideoCubit storyVideoCubit = StoryVideoCubit.get();
  bool _callInit = false;
  bool _pauseAfterInit = false;
  bool _dontCallOnFinish = false;

  // -------------------------- init --------------------------
  void init({bool autoPlay = true}) async {
    if (allStoryVideo.videoPath == null) return; // no video don't do anything
    if (isPlayerInit) return; // initialized before
    if (_callInit) return;
    _callInit = true;


    Uri? videoUrl = Uri.tryParse(allStoryVideo.videoPath ?? ''); // get url
    if (videoUrl == null) return; // not valid url don't do anything
    _player = VideoPlayerController.networkUrl(videoUrl); // set url to player
    _player?.addListener(_listener); // add listener
    await _player?.initialize(); // initialize
    if (autoPlay && !_pauseAfterInit) await onTapPlay(); // play the video
    _callInit = false;
  }



  bool _checkIfResendSeen = false;
  Duration? lastDurationBeforeHideVideo;

  void onVideoHide() {
    _checkIfResendSeen = true;
    lastDurationBeforeHideVideo = _player?.value.position;
    _sendSeenVideoLocal = false;
  }


  // -------------------------- data --------------------------
  bool get isPlayerInit => _player?.value.isInitialized ?? false; // is the player initialized
  bool get isPlaying => _player?.value.isPlaying ?? false; // is the player playing
  bool get isBuffering => _player?.value.isBuffering ?? false; // is the player isBuffering
  String get title => allStoryVideo.product?.name ?? ""; // get the title
  String get currentPositionTime => (_player?.value.position).toStringFormat(); // get current time
  VideoPlayerController? get player => _player; // return the original player controller
  double get aspectRatio => _player?.value.aspectRatio ?? 1; // player specific aspect ratio
  bool get isMuted => _player?.value.volume == 0; // is player muted

  bool get isMeOwnerThisStory => loginResponse.isMe(user?.id);


  User? get user => allStoryVideo.user;

  String? get userImg => allStoryVideo.user.getImg(allStoryVideo.user?.photo);

  // -------------------------- taps --------------------------

  void onTapUser() {
    if (allStoryVideo.user?.id == null) return;
    onTapPauseWithCache();
    // navigateTo(null, UserProfileClips(userId: _clip.user?.id));
  }

  bool _sendSeenVideoLocal = false; // if see video before don't call send view api
  void _sendSeenVideo() {
    if (_sendSeenVideoLocal) return;
    _sendSeenVideoLocal = true;
    if (loginResponse.isNotHaveToken) return;
    StoryCubit.get(navigatorKey.currentState!.context).seenVideoStory(storyId: allStoryVideo.id.toString());
  }

  void disposeOnlyPlayer() async {
    await _player?.dispose();
    _callInit = false;
    _player = null;
  }

  void onTapPlayOrStop() => isPlaying ? _player?.pause() : _player?.play(); // stop the player if play and play if stop

  Future onTapPlay() async {
    // send seen after play
    _sendSeenVideo();

    return isPlaying ? null : await _player?.play();
  } // stop the player if play and play if stop

  void onTapPause() => isPlaying ? _player?.pause() : null; // stop the player if play and play if stop

  void onTapPauseWithCache() {
    _player?.pause();
    _pauseAfterInit = true;
  } // stop the player if play and play if stop

  void onTapMuteOrUnMute() => _player?.setVolume(isMuted ? 1 : 0); // mute and un mute


  void _listener() {
    notifyListeners();
    // check if user seen 1 sec to send view
    _checkIfUserSeen1Sec();

    // check if video finished
    if (_player?.value.position == _player?.value.duration) {
      if ((_player?.value.position.inMilliseconds ?? 0) == 0) return;
      onTapPause();
      if (onFinish != null && !_dontCallOnFinish) onFinish!(controllerId);
      // Video has finished playing
    }
  }

  void _checkIfUserSeen1Sec() {
    // check if user seen 1 sec to send view
    if (!_checkIfResendSeen) return;
    int diff = (_player?.value.position.inMilliseconds ?? 0) - (lastDurationBeforeHideVideo?.inMilliseconds ?? 0);
    if (diff >= 1000) {
      _sendSeenVideo();
      _checkIfResendSeen = false;
    }
  }

  void onTapAddStory() {
    _player?.pause();
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
    }else {
      // return ;
      navigateTo(widget: AddStoryScreen(
          // title: allStoryVideo.product?.name ?? "",
          // productId: allStoryVideo.product?.id.toString() ?? ''
      ));
    }

  }

  void onTapLikeStory() {
    if (loginResponse.isNotHaveToken) {
      _player?.pause();
      showDialogUMustLoginIfNotLogin();
    }else {

      if (allStoryVideo.isLikeVideo == true){
        allStoryVideo.isLikeVideo = false;
        allStoryVideo.likes = allStoryVideo.likes! - 1;
      }else if (allStoryVideo.isLikeVideo == false){
        allStoryVideo.isLikeVideo = true;
        allStoryVideo.likes = allStoryVideo.likes! + 1;
      }

      StoryCubit.get(navigatorKey.currentState!.context)
          .likeVideoStory(storyId: allStoryVideo.id.toString() ?? "",isHistoryStory: false);
    }
    notifyListeners();
  }

  void onTapDeleteStory() {
    _player?.pause();
    print('_allStoryVideo ${allStoryVideo.id.toString()}');
    showDialog<void>(context: navigatorKey.currentState!.context,
      builder: (context) {
        return AlertDeleteStoryFabric(
          fabricStoryId: allStoryVideo.id.toString() ?? "",);
      },);

  }

  void onTapHistory() {
    _player?.pause();
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
    } else {
      navigateTo(context: navigatorKey.currentState!.context, widget: const StoryHistory());
    }
  }

  onTapShare() async{
    _player?.pause();
    var firebaseDynamicLinkService = await FirebaseDynamicLinkService.shareVideoStory(
       storyDataModel: ShareVideoStoryDataModel(
         productId: allStoryVideo.product?.id.toString(),
         productName: allStoryVideo.product?.name,
         storyId: allStoryVideo.id.toString(),
         userId: allStoryVideo.user?.id,
         storyIsLike: allStoryVideo.isLikeVideo,  /// todo change to 1 or 0 from api data
         storyLikeNumberViews: allStoryVideo.likes, /// todo change to number like views
         storyNumberViews: allStoryVideo.views.toString(),
         videoPath: allStoryVideo.videoPath
       )
    );
    await Share.share('${allStoryVideo.product?.name ?? ""} \n $firebaseDynamicLinkService');
  }

  onTapBack() {
    _player?.pause();
    backScreen();
  }

  void backScreen() {
    navigateAndFinish(widget: const AppLayout(index: 0),context: navigatorKey.currentState!.context);
  }

}

