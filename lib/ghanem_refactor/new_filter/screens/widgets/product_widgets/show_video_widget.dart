import 'dart:async';
import 'dart:io';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
 import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../../../../../app/utils/app_palette.dart';


class ShowVideoWidet extends StatefulWidget {
   const  ShowVideoWidet({super.key,required this.videoUrl ,
      this.widgetDelStory,
     this.isLocal=false,
     this.volume=0,

       this.enableVideoClose=true, this.widgetWaitingPlaceHolder});

   final  String? videoUrl ;
   final Widget? widgetDelStory,widgetWaitingPlaceHolder;
   final bool isLocal,enableVideoClose;
   final double volume;

  @override
  State<ShowVideoWidet> createState() => _ShowVideoWidetState();
}

class _ShowVideoWidetState extends State<ShowVideoWidet> {

    VideoPlayerController? _controller;

    final kCacheManager = CacheManager(
      Config(
         "kReelCacheKey",
        // stalePeriod: const Duration(days: 5),
        stalePeriod: const Duration(days: 3),
        maxNrOfCacheObjects: 25,
        repo: JsonCacheInfoRepository(databaseName: "kReelCacheKey"),
        fileService: HttpFileService(),
      ),
    );
  void initPlayer() async {

    var  fileInfo = await (  kCacheManager).getFileFromCache('${widget.videoUrl}' );
    _controller =fileInfo==null?
(    widget.isLocal?VideoPlayerController.file(
    File('${widget.videoUrl}' )):VideoPlayerController.networkUrl(
        Uri.parse('${widget.videoUrl}' ))):
    VideoPlayerController.file(fileInfo.file);


    _controller?.initialize().whenComplete(( ) {
      // Ensure the first frame is shown after the video is initialized,
        // even before the play button has been pressed.
        setState(() {});
        if (fileInfo==null) {
           kCacheHome: kCacheManager .downloadFile('${widget.videoUrl}');
        }
      });
    if (!widget.enableVideoClose) {
      _controller?.setVolume(widget.volume);
    }
     _controller?.play();
     setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
     super.dispose();
  }

  @override
  void initState() {
    super.initState();

    initPlayer();
   }


backScreen(){
  _controller?.pause();
  _controller = null;
  _controller?.dispose();
  // chewieController?.dispose();
  Navigator.pop(context);
}
   late var width=MediaQuery.of(context).size.width;
    late var height=MediaQuery.of(context).size.height;
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return _controller==null?const SizedBox.shrink():
    widget.enableVideoClose?
    Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvoked: (didPop) {
            if(didPop) return;
            backScreen();

            },
          child: SizedBox(
              // height:context.height,
              width: MediaQuery.of(context).size.width,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isPlayOrPause = true;
                    timePlayOrPauseVideo();
                    _controller!.value.isPlaying ?
                    _controller?.pause() :
                    _controller!.value.isCompleted ?
                    _controller?.play() :
                    _controller?.play();
                  });
                },
                child: buildStack(context),
              )),
        ),
      ),
    ):buildStack(context);
  }

  Stack buildStack(BuildContext context) {
    return Stack(

                children: [

                  _controller!.value.isInitialized  ?
                  Align(
                      alignment: Alignment.center,
                      child: SizedBox(
                        // height: context.height*0.6  ,
                        height:width/_controller!.value.aspectRatio ,
                          width: width,
                          child: VideoPlayer(_controller!)))
                      : widget.widgetWaitingPlaceHolder??SizedBox(
                        // height:  height,
                        // width:  width,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                waitingVideoLoading(),
                              ],
                            ),
                          ],
                        ),
                      ),
                  if(widget.enableVideoClose)
                    ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          GestureDetector(
                            onTap:backScreen ,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Card(
                                child: Container(
                                  width: 25.w,
                                  height: 25.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColor .white,
                                  ),
                                  child: Center(child: Icon(Icons.close,size: 15.w,color: AppColor  .primary,)),
                                ),
                              ),
                            ),
                          ),
                          if (widget.widgetDelStory!=null)
                            ...[
                              Spacer(),
                              widget.widgetDelStory!,
                              5.horizontalSpace
                            ]


                        ],
                      ),

                      Visibility(
                          visible: (_controller?.value.isInitialized  == true && isPlayOrPause == true) ? true : false,
                          child: playOrPauseVideo())
                    ]

                ],
              );
  }

  bool? isPlayOrPause;

  void timePlayOrPauseVideo(){

    Timer(const Duration(seconds: 1), () {

      isPlayOrPause = false;
      setState(() {});
    });
  }

  Widget playOrPauseVideo () =>
      Positioned(
        left: 170,
        right: 170,
        top: 170,
        bottom: 170,
        child: Container(
          decoration:   const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,

          ),
          child: Icon(_controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,color: AppColor .primary,size: 35.r,),
        ),
      );


  Widget waitingVideoLoading ()=>
      SizedBox(
        height: 50,
        width: 50,
        child: CircularProgressIndicator()
      );



}
