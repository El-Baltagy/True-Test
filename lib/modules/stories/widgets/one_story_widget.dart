import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class OneStoryWidget extends StatefulWidget {
  final OneStoryFullScreenController controllerPage;

  const OneStoryWidget({super.key, required this.controllerPage});

  @override
  State<OneStoryWidget> createState() => _OneStoryWidgetState();
}

class _OneStoryWidgetState extends State<OneStoryWidget> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.controllerPage.playOrPause,
      child: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.black,
        child: widget.controllerPage.isInit ? buildPlayer() : const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget buildPlayer() {
    String gg = "https://img.freepik.com/free-photo/gradient-iphone-wallpaper-oil-bubble-water-background_53876-176849.jpg?size=626&ext=jpg&ga=GA1.1.1546980028.1703462400&semt=ais";
    return Image.network(gg,fit: BoxFit.fill);
    return Center(
      child: AspectRatio(
        aspectRatio: widget.controllerPage.videoController!.value.aspectRatio,
        child: Chewie(controller: widget.controllerPage.chewieController!),
      ),
    );
  }

  // ====================== voids =======================

  bool _isCallFinish = false;

  void init() async {
    await widget.controllerPage.initVideo();
    widget.controllerPage.videoController?.addListener(() {
      int current = widget.controllerPage.videoController?.value.position.inMilliseconds ?? 0;
      int maxSec = widget.controllerPage.videoController?.value.duration.inMilliseconds ?? 0;
      int diff = maxSec - current;
      if (diff <= 150 && !_isCallFinish) {
        if (widget.controllerPage.onFinish != null) widget.controllerPage.onFinish!();
        _isCallFinish = true;
      }
    });

    _refresh();
  }

  @override
  void dispose() {
    widget.controllerPage.destroy();
    super.dispose();
  }
}

class OneStoryFullScreenController extends ChangeNotifier {
  String url;
  final Function()? onFinish;
  final Function(int id)? onFinishInit;
  final int id;

  OneStoryFullScreenController( {required this.url,required this.id, this.onFinishInit, this.onFinish});

  VideoPlayerController? videoController;
  ChewieController? chewieController;

  bool isLoadingInit = false; // just to listing if loading

  // ========================= gets ==============================
  bool get isInit => videoController?.value.isInitialized ?? false;

  // ========================= voids ==============================

  Future<bool> initVideo() async {
    if(isInit) return true;
    print("initVideo");
    if (videoController != null) return true;
    Uri? uri = Uri.tryParse(url); // check if url is valid before call video
    if (uri == null) return false;
    videoController = VideoPlayerController.networkUrl(uri);
    isLoadingInit = true; // update loading state
    await videoController!.initialize(); // init video player
    chewieController = ChewieController(
      videoPlayerController: videoController!,
      autoPlay: true,
      looping: false,
      showOptions: false,
      allowFullScreen: false,
    );
    // await videoController!.play();
    isLoadingInit = false; // update loading state
    if (onFinishInit != null) onFinishInit!(id);
    if (_distroyAfterInit) destroy();
    if (_destroyForEverAfterInit) destroyForEver();
    return true;
  }

  bool _distroyAfterInit = false;
  bool _destroyForEverAfterInit = false;

  Future<void> destroy() async {
    if (!isInit) _distroyAfterInit = true;
    if (isInit) {
      print("dispose controller");
      await chewieController?.pause();
      await videoController?.dispose();
      chewieController?.dispose();
      videoController = null;
      chewieController = null;
    }
  }

  Future<void> destroyForEver() async {
    if (!isInit) _destroyForEverAfterInit = true;
    if (isInit) {
      print("_destroyForEverAfterInit controller");
      await videoController?.pause();
      await videoController?.dispose();
      chewieController?.dispose();
      videoController = null;
      chewieController = null;
      dispose();
    }
  }

  // if u go advanced with this class please split this method
  void playOrPause() async {
    if (videoController == null) return;
    (videoController!.value.isPlaying) ? await videoController?.pause() : await videoController?.play();
  }

  @override
  void dispose() {
    destroy();
    super.dispose();
  }
}
