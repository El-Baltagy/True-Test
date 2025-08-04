 import 'dart:async';
import 'dart:io';
  import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
 import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/extensions/context_get_x.dart';
 import 'package:video_player/video_player.dart';

import '../../../app/utils/app_palette.dart';
import 'image_video.dart';



class AddVideoProductWidget extends StatefulWidget {
  File? videoFile;


  void Function()? onTapDeleteImage;
  void Function(File?) filePicked;
   VideoPlayerController? videoPlayerController;

    AddVideoProductWidget({super.key,required this.videoFile,required this.videoPlayerController,

      required this.filePicked,
      required this.onTapDeleteImage,
    });

  @override
  State<AddVideoProductWidget> createState() => _AddVideoProductWidgetState();
}

class _AddVideoProductWidgetState extends State<AddVideoProductWidget> {



  bool? isPlayOrPause;





  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (widget.videoFile != null && widget.videoPlayerController != null)
          widget.videoPlayerController!.value.isInitialized
              ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              shopImageWidget(
                  SizedBox(
                    width: context.width*0.9,
                    height: context.height/2,
                    child: Card(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(7.r),
                          child: AspectRatio(
                              aspectRatio: widget.videoPlayerController!.value.aspectRatio,
                              child: VideoPlayer(widget.videoPlayerController!)),
                        )
                    ),
                  ),widget.onTapDeleteImage
              ),
            ],
          ) : Container()
        else
          GestureDetector(
            onTap: () =>  ImageVideoHelper.chooseVideo(context, filePicked: widget.filePicked),
            child: SizedBox(

              child: Container(

                margin:   EdgeInsets.symmetric(horizontal: 20.w),
                height: context.height/2,
                decoration: BoxDecoration(
                    color: AppColor.lightGrey,
                    borderRadius: BorderRadius.circular(10.r)
                  // shape: BoxShape.circle
                ),
                child: Center(child: Icon(Icons.play_arrow,color: AppColor.primary,size: 25.w,)),
              ),
            ),
          ),
      ],
    );
  }


  void timePlayOrPauseVideo(){
    print('value Durationss');
    Timer(const Duration(seconds: 1), () {
      print('value Durationss');
      isPlayOrPause = false;
      setState(() {});
    });
  }

  Widget playOrPauseVideo() =>
      GestureDetector(
        onTap: () {
          isPlayOrPause = true;
          timePlayOrPauseVideo();
          widget.videoPlayerController!.value.isPlaying
              ? widget.videoPlayerController?.pause() :
          widget.videoPlayerController!.value.isCompleted ?
          widget.videoPlayerController?.play()
              : widget.videoPlayerController?.play();
          setState(() {});
        },
        child: SizedBox(
          height: 35.h,
          width: 35.w,
          child: CircleAvatar(
            backgroundColor: AppColor.white,
            radius: 50.r,
            child: Icon(widget.videoPlayerController!.value.isPlaying ?
            Icons.pause : Icons.play_arrow,color: AppColor.primary,size: 25.r,),
          ),
        ),
      );

  Widget shopImageWidget (widgetIcon,onTapDeleteImage) =>
      GestureDetector(
        onTap: () {
          isPlayOrPause = true;
          timePlayOrPauseVideo();
          widget.videoPlayerController!.value.isPlaying
              ? widget.videoPlayerController?.pause() :
          widget.videoPlayerController!.value.isCompleted ?
          widget.videoPlayerController?.play()
              : widget.videoPlayerController?.play();
          setState(() {});
        },
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  // border: Border.all(color: AppColors.white, width: 2)
              ),
              child: Stack(
                children: [
                  widgetIcon,
                  Padding(
                    padding: EdgeInsets.all(5.r),
                    child: Align(
                      alignment:context.locale.languageCode == "en" ? Alignment.topRight : Alignment.topLeft,
                      child: GestureDetector(
                        onTap: onTapDeleteImage,
                        child: Container(
                          width: 20.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(45),
                              color:AppColor.colorAppsRed.withOpacity(1)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Icon(Icons.close,size: 15.r,color: AppColor.primary)
                             ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Visibility(
                        visible:  isPlayOrPause == true ? true : false,
                            child: playOrPauseVideo()),
                  )
                ],
              ),
            ),
          ],
        ),
      );

}
