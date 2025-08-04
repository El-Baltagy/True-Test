import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/video_player_controller.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/widget/story_video_player_options_widget/story_video_player_options.dart';
import 'package:video_player/video_player.dart';

import '../../../../../app/utils/app_palette.dart';
import '../../../../../translations/locale_keys.g.dart';

class StoryVideoScreen extends StatefulWidget {
  final VideoStoryPlayerController controller;
  final bool autoInitAndStop;
  const  StoryVideoScreen({super.key, required this.controller, this.autoInitAndStop = true});

  @override
  State<StoryVideoScreen> createState() => _StoryVideoScreenState();
}

class _StoryVideoScreenState extends State<StoryVideoScreen> {
  late final VideoStoryPlayerController _controller = widget.controller;

  @override
  void initState() {
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
    _controller.init();
    super.initState();
  }

  @override
  void dispose() {
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values); // to re-show bars
    if (widget.autoInitAndStop) _controller.dispose();
    _controller.onVideoHide();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // return SizedBox();
    return PopScope(
      canPop: false,
      onPopInvoked: (v)async{
        if(v)return;
        print("pfepf");
        _controller.onTapBack();
      },
      child: Container(
          color: Colors.black54,
          child: body()),
    );
  }

  Widget body() {
    return Stack(
        // fit: StackFit.expand,
        children: [
      _controller.isPlayerInit
          ? Container(
        alignment: Alignment.center,
              child: GestureDetector(
                onTap: _controller.onTapPlayOrStop,
                child: AspectRatio(
                  aspectRatio: _controller.aspectRatio,
                  child: VideoPlayer(_controller.player!),
                ),
              ),
            )
          :
      buildLoading(),
      if (!_controller.isPlaying && !_controller.isBuffering && _controller.isPlayerInit) playButton(),
      if (_controller.isBuffering) const Center(child: CircularProgressIndicator(color: AppColor.primary, strokeWidth: 1)),
      Padding(
        padding: const EdgeInsets.only(top: 30,bottom: 50),
        child: StoryVideoPlayerWidget(controller: _controller),
      ),
    ]);
  }

  Widget playButton() => Center(
    child: GestureDetector(
      onTap: _controller.onTapPlayOrStop,
      child: Container(
          // padding: const EdgeInsets.all(6),
          decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
          child: const Icon(Icons.play_arrow, size: 40, color: AppColor.primary)),
    ),
  );

  Widget buildLoading() => Stack(
    children: [
      Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Center(child: CircularProgressIndicator(color: Colors.white)),
              const SizedBox(height: 10),
              Text(
                "${LocaleKeys.loading.tr()}...",
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
    ],
  );
}
