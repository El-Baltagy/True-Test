import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/share_video_story_data_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/widget/user_player_icon_widget.dart';

import '../../../../../../../app/services/shared_methods.dart';
import '../../../../../../../app/shared/base_cubit/block_builder_widget.dart';
import '../../../../../../../app/utils/app_palette.dart';
import '../../../../../../../app/utils/components.dart';
import '../../../../../../../main.dart';
import '../../../../../widgets/ticker_widget.dart';
import '../../../../product_details_screen/product_details_screen_v2.dart';
import '../../../data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import '../../../data/cubit/story_cubit/story_cubit.dart';
import '../../../video_player_controller.dart';
import '../controller/story_video_details_controller.dart';

class StoryVideoSinglePlayerWidget extends StatefulWidget {
  final StoryVideoDetailsController controller;
  final bool? isShareStory,enableAdd;
  const StoryVideoSinglePlayerWidget({super.key,
    required this.controller,
    required this.enableAdd,
    required this.isShareStory});

  @override
  State<StoryVideoSinglePlayerWidget> createState() => _StoryVideoSinglePlayerWidgetState();
}

class _StoryVideoSinglePlayerWidgetState extends State<StoryVideoSinglePlayerWidget> {
  late final StoryVideoDetailsController _controller = widget.controller;

  @override
  void initState() {
    _controller.addListener(() {
      if (mounted) setState(() {});
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const SizedBox(height: 5),
                header( widget.enableAdd!),
                const Spacer(),
                Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                            width: 50,
                            child: Column(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.center, children: [
                              buildLikes(),
                              const SizedBox(height: 5),
                              buildViews(),
                              const SizedBox(height: 10),
                              buildShare(),
                            ])),
                        const SizedBox(height: 10),

                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                if (_controller.isPlayerInit) seek3(),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ],
    );
  }


  Widget seek3() {
    return ProgressBar(
      timeLabelLocation: TimeLabelLocation.sides,
      thumbColor: const Color(0xffe1dfdf),
      barHeight: 3,
      // 3.h,
      thumbRadius: 8,
      baseBarColor: const Color(0xffe1dfdf),
      bufferedBarColor: AppColor.primary.withOpacity(.5),
      progressBarColor: AppColor.primary,
      timeLabelTextStyle: const TextStyle(color: Colors.white, fontSize: 0),

      progress: _controller.player?.value.position ?? Duration.zero,
      buffered: _controller.player?.value.buffered.firstOrNull?.end ?? Duration.zero,
      total: _controller.player?.value.duration ?? Duration.zero,
      // timeLabelType: TimeLabelType.totalTime,
      onSeek: _controller.player?.seekTo,
    );
  }

  InkWell muteUnMute() {
    return InkWell(
      onTap: _controller.onTapMuteOrUnMute,
      child: Icon(_controller.isMuted ? Icons.volume_off : Icons.volume_up,
          color: Colors.white,
          size: 30,
          shadows: [BoxShadow(color: Colors.grey.withOpacity(0.5), spreadRadius: 5, blurRadius: 7, offset: const Offset(0, 3))]),
    );
  }

  InkWell showHistory() {
    return InkWell(
      onTap: _controller.onTapHistory,
      child: Icon(Icons.history, color: Colors.white, size: 30, shadows: defaultShadow()),
    );
  }

  InkWell addStory() {
    return InkWell(
      onTap: () => _controller.onTapAddStory(),
      child: Icon(Icons.add, color: Colors.white, size: 30, shadows: defaultShadow()),
    );
  }

  InkWell deleteStory() {
    return InkWell(
      onTap: () => _controller.onTapDeleteStory(),
      child: Icon(Icons.delete, color: Colors.white, size: 30, shadows: defaultShadow()),
    );
  }



  IconData getBackIcon() {
    return Icons.arrow_back_ios_outlined;
    // final TextDirection direction = Directionality.of(navigatorKey.currentContext!);
    // if (direction == TextDirection.ltr) return Icons.arrow_back_ios_outlined;
    // return Icons.arrow_forward_ios_outlined;
  }

  Widget header(bool enableAdd) {
    return Row(children: [
      InkWell(onTap: ()=> _controller.onTapBack(isShareStory: widget.isShareStory),
          child: Icon(getBackIcon(), color: Colors.white, shadows: defaultShadow())),
      Expanded(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const SizedBox(width: 10),
            nameStoryWidget(),
            const SizedBox(width: 10),
            if(_controller.isMeOwnerThisStory == true) deleteStory(),
           if(enableAdd)
           ...[ const SizedBox(width: 10),
            addStory(),
            ],
            const SizedBox(width: 10),
            showHistory(),
            const SizedBox(width: 10),
            muteUnMute()
          ],
        ),
      )
    ]);
  }

  Widget nameStoryWidget() {
    return GestureDetector(
      onTap: () {
        _controller.player?.pause();
        navigateTo(widget:   ProductDetailsScreenV2(productId: _controller.shareVideoStoryDataModel?.productId ?? "",));
        setState(() {});
      },
      child: Container(
        height: 45.h,
        width: 100.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: AppColor.primary,
        ),
        child:  Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Center(
            child: TickerWidget(
              txt: _controller.title,
              fontSize: 14,
              textStyle: const TextStyle(color: AppColor.white, overflow: TextOverflow.ellipsis, fontWeight: FontWeight.normal),
            ),
          ),
        ),
      ),
    );
  }

  // Widget buildCommentListner() {
  //   return BlockBuilderWidget<StoryVideoCubit, StoryVideoApiTypes>(
  //     types: const [StoryVideoApiTypes.commentsCount],
  //     showOnlyBodyInAllCases: true,
  //     body: (_) => GestureDetector(
  //       onTap: _controller.onTapComments,
  //       child: Column(
  //         children: [
  //           Transform.translate(offset: const Offset(0, 0), child: Icon(Icons.comment, color: Colors.white, size: 22, shadows: defaultShadow())),
  //           Text(_controller.comments.toString(),
  //               style: const TextStyle(color: Colors.white, shadows: [BoxShadow(color: Colors.black, blurRadius: 5)])),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget buildLikes() {
    return  GestureDetector(
      onTap: () => _controller.onTapLikeStory(),
      child: BlocConsumer<StoryCubit,StoryState>(
        listener: (context, state){},
        builder: (context, state) => buildLove(),
      ),
    );
  }

  List<Shadow> shadowsGrey([bool txt = false]) => [const Shadow(color: AppColor.black, blurRadius: 5)];



  Widget buildLove() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          Icon(
            Icons.favorite,
            color: _controller.shareVideoStoryDataModel?.storyIsLike == true ? AppColor.primary : Colors.white,
            size: 25,
            shadows: defaultShadow(),
          ),
          // Text(_controller.likeNumberView, style: TextStyle(color: Colors.white, shadows: shadowsGrey())),
          Text(_controller.likeNumberView.toString(), style: TextStyle(
              color: Colors.white, shadows: shadowsGrey())),
        ],
      ),
    );
  }

  // Widget buildUser() {
  //   if (_controller.user == null) return const SizedBox();
  //   return UserPlayerIconWidget(
  //     onTapUser: _controller.onTapUser,
  //     userImg: _controller.userImg ?? '',
  //     showFollow: true,
  //     // showFollow: !_controller.isUserFollowed && !_controller.isMeOwnerThisClip,
  //   );
  // }

  Widget buildViews() {
    return Column(children: [
      Transform.translate(offset: const Offset(0, 2), child: Icon(Icons.play_arrow_sharp, color: Colors.white, size: 30, shadows: defaultShadow())),
        Text(_controller.numberViews,
          style: const TextStyle(color: Colors.white, fontSize: 14, shadows: [BoxShadow(color: Colors.black, blurRadius: 5)]))
    ]);
  }

  Widget buildShare() {
    // return Icon(Icons.send_outlined,color: Colors.white);
    return GestureDetector(
        onTap: _controller.onTapShare,
        child: Transform.rotate(
            angle: context.locale.languageCode != "ar" ? 24 : 24,
            child: Icon(
              Icons.send,
              color: AppColor.white,
              shadows: defaultShadow(),
            )));
  }

  // Widget buildDownload() {
  //   return GestureDetector(
  //       onTap: _controller.onTapDownloadPDF,
  //       child: SvgPicture.asset('assets/svg/pdf.svg', fit: BoxFit.scaleDown, color: Colors.white, height: 30.sp, width: 30.sp));
  // }

  List<Shadow> defaultShadow() {
    return [BoxShadow(color: Colors.black.withOpacity(0.4), spreadRadius: 5, blurRadius: 7, offset: const Offset(0, 3))];
  }

// Widget shadow({required Widget child, double paddingHorizontal = 0}) {
//   return Container(
//     // padding: EdgeInsets.symmetric(horizontal: paddingHorizontal),
//     // padding: const EdgeInsets.symmetric(horizontal: 0),
//     decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black26.withOpacity(.1)),
//     child: Center(child: child),
//   );
// }


}
