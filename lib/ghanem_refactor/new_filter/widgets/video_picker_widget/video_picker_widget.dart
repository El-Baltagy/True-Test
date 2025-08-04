import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/show_selecet_camera_or_galary.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:video_player/video_player.dart';

class VideoPickerWidget extends StatefulWidget {
  final VideoPickerController controller;

  const VideoPickerWidget({super.key, required this.controller});

  @override
  State<VideoPickerWidget> createState() => _VideoPickerWidgetState();
}

class _VideoPickerWidgetState extends State<VideoPickerWidget> {
  @override
  void initState() {
    widget.controller.init();
    widget.controller.addListener(() {
      if (mounted) setState(() {});
    });
    print("initVideoUrl widget.controller");

    super.initState();
  }

  // @override
  // void dispose() {
  //   widget.controller.destroyVideoController();
  //   widget.controller.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => widget.controller.onTapPick(context),
      child: Stack(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(8.r), color: Colors.white, border: Border.all(width: 2, color: AppColor.lightGrey)),
            child: body(),
          ),
          if (widget.controller.currentFile != null )
            Positioned(
              top: 3,
              right: 3,
              child: GestureDetector(
                onTap: widget.controller.deleteVideo,
                child: const Icon(Icons.close, color: Colors.red, size: 15),
              ),
            ),
        ],
      ),
    );
  }

  Widget body() {
    print("widget.controller.currentFile : ${widget.controller.currentFile}");
    if (widget.controller.currentFile != null || widget.controller.initVideoUrl != null) {
      if (! (widget.controller.videoController?.value.isInitialized??true)) return const Center(child: CircularProgressIndicator());
      return selectedVideo();
    }
    return noVideo();
  }

  Widget noVideo() {
    return Center(
      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            // color: Colors.white,
          ),
          padding: const EdgeInsets.all(2),
          child: Image.asset(
            "assets/images/circle Play video.png",
            width: 24,
            height: 24,
          )
          // child: const Icon(Icons.add, color: AppColor.primary)
          ),
    );
  }

  Widget selectedVideo() {
    // if (widget.controller.videoController == null) return const SizedBox();
    if (widget.controller.videoController == null) return Center(child: const CircularProgressIndicator());
    return Center(
      child: AspectRatio(
        aspectRatio: widget.controller.videoController!.value.aspectRatio,
        child: VideoPlayer(widget.controller.videoController!),
      ),
    );
  }
}

class VideoPickerController extends ChangeNotifier {
  final Function(File? video)? onChange;
  File? currentFile;
  VideoPlayerController? videoController;

   String? initVideoUrl;

  VideoPickerController({this.onChange, this.initVideoUrl});

  void init() {
    print("initVideoUrl : $initVideoUrl");
     if (initVideoUrl != null) {
       initVideoPlayerFromUrl(initVideoUrl!);
     }
  }

  bool isPlayerLoading = false;
  final ImagePicker _picker = ImagePicker();

  void deleteVideo() {

    if (currentFile == null) return;
    initVideoUrl = null;
    currentFile = null;
    destroyVideoController();
    notifyListeners();
    _callOnChangeParent();
  }

  void onTapPick(context) async {
    ButtonCameraType type = await showPopupChoseCameraOrGalary(context, isImage: false);
    if (type == ButtonCameraType.gallery) _takePhoto(ImageSource.gallery);
    if (type == ButtonCameraType.camera) _takePhoto(ImageSource.camera);
  }

  Future _takePhoto(ImageSource source) async {
    initVideoUrl = null;
    XFile? xFile = await _picker.pickVideo(source: source);
    if (xFile != null) {

      currentFile = File(xFile.path);
      initVideoPlayer();
    }
    if (xFile == null) currentFile = null;
    _callOnChangeParent();
    notifyListeners();
  }

  Future initVideoPlayerFromUrl(String url) async {

    print("initVideoPlayerFromUrl $url");
    Uri? uri = Uri.tryParse(url);
    if (uri == null) return;
    print("initVideoPlayerFromUrl $url");

    await destroyVideoController();
    // dispose();
    isPlayerLoading = true;
    videoController = VideoPlayerController.networkUrl(uri);
    await videoController!.initialize();
    print("initVideoPlayerFromUrl ${videoController?.value.isInitialized}");
    await videoController!.setVolume(0);
    await videoController!.play();
    print("${videoController?.hasListeners}");
    isPlayerLoading = false;
    notifyListeners();
  }

  Future initVideoPlayer() async {
    await destroyVideoController();
    isPlayerLoading = true;
    videoController = VideoPlayerController.file(currentFile!);
    await videoController!.initialize();
    // await videoController!.setVolume(0);
    await videoController!.play();
    isPlayerLoading = false;
    notifyListeners();
  }

  Future destroyVideoController() async {
    if (videoController == null) return;
    await videoController!.dispose();
    videoController = null;
  }

  void _callOnChangeParent() {
    if (onChange != null) onChange!(currentFile);
  }
}
