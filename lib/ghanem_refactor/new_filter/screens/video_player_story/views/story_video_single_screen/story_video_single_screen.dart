
import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_video_single_screen/widget/story_video_player_single_options.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:video_player/video_player.dart';

import '../../../../../../app/utils/app_palette.dart';
import '../../../../../../main.dart';
import '../../../../../../translations/locale_keys.g.dart';
import '../../data/cubit/story_cubit/story_cubit.dart';
import '../../data/model/share_video_story_data_model.dart';
import '../../video_player_controller.dart';
import '../../widget/story_video_player_options_widget/story_video_player_options.dart';
import 'controller/story_video_details_controller.dart';

class StoryVideoSingleScreen extends StatefulWidget {
  const StoryVideoSingleScreen({super.key,
    required this.storyDataModel,
      this.isProdutDetailsScreen=false,
    required this.isShareStory});
  final ShareVideoStoryDataModel? storyDataModel;
  final bool? isShareStory;
  final bool isProdutDetailsScreen;
  @override
  State<StoryVideoSingleScreen> createState() => _StoryVideoSingleScreenState();
}

class _StoryVideoSingleScreenState extends State<StoryVideoSingleScreen> {


  void _refresh(){
    if (mounted) setState(() {});
  }

  late final StoryVideoDetailsController _controller = StoryVideoDetailsController(_refresh);

 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // _controller = VideoPlayerClipController(widget.allStoryVideoResponseModel!);
    // _controller.addListener(() {
      // if (mounted) setState(() {});
    // });

    /// object data on share video story data model equals data on this object on Story Video Details Controller
    _controller.shareVideoStoryDataModel = widget.storyDataModel;

    _controller.initStoryDetails(_controller.shareVideoStoryDataModel?.videoPath ?? "").
    whenComplete(() => setState(() {}));


    // print('_controller.shareVideoStoryDataModel ${_controller.shareVideoStoryDataModel?.videoPath}');
    // print('_controller.shareVideoStoryDataModel ${_controller.shareVideoStoryDataModel?.productId}');
    // print('_controller.shareVideoStoryDataModel ${_controller.shareVideoStoryDataModel?.productName}');
    // print('_controller.shareVideoStoryDataModel ${_controller.shareVideoStoryDataModel?.videoPath}');
    // print('_controller.shareVideoStoryDataModel ${widget.isShareStory}');
  }


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
    _controller.onVideoHide();
  }

  @override
  Widget build(BuildContext context) {
   // return SizedBox();
    return PopScope(
      canPop: false,
      onPopInvoked: (v)async{
        if(v)return;
        print("pfepf");
        _controller.onTapBack(isShareStory: widget.isShareStory);
      },
      child: Scaffold(
          backgroundColor: Colors.black54,
          body:
          Stack(
              fit: StackFit.expand,
              children: [

                _controller.isPlayerInit ?
                Container(
                  alignment: Alignment.center,
                  child: GestureDetector(
                    onTap: _controller.onTapPlayVideo,
                    child: AspectRatio(
                      aspectRatio: _controller.player!.value.size.width/_controller.player!.value.size.height,
                      child: VideoPlayer(_controller.player!),
                    ),
                  ),
                ) : buildLoading(),

                Visibility(
                    visible: (_controller.isPlayerInit && _controller.isPlaying == true) ? true : false,
                    child: playButton()),

                Visibility(
                    visible: (_controller.isPlayerInit) ? true : false,
                    child: Positioned.fill(
                        child: StoryVideoSinglePlayerWidget(
                          enableAdd:! widget.isProdutDetailsScreen ,
                          controller: _controller,isShareStory: widget.isShareStory,))),

              ])
      ),
    );
  }



 Widget playButton() => Center(
   child: GestureDetector(
     onTap: _controller.onTapPlayVideo,
     child: Container(
       // padding: const EdgeInsets.all(6),
         decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
         child:   Icon(_controller.player?.value.isPlaying == true ? Icons.pause : Icons.play_arrow, size: 40, color: AppColor.primary)),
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
