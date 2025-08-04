import 'package:flutter/material.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../story_video_screen.dart';
import 'auto_scroll_story_controller.dart';

class AutoScrollClipScreen extends StatefulWidget {
  final AutoScrollStoryController controller;
  const AutoScrollClipScreen({super.key, required this.controller});

  @override
  State<AutoScrollClipScreen> createState() => _AutoScrollClipScreenState();
}

class _AutoScrollClipScreenState extends State<AutoScrollClipScreen> {
  AutoScrollStoryController get _controller => widget.controller;

  @override
  void initState() {
    // print("onTapCategory onTapCategory");
    _controller.init();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.black,
      child: PageView(
        scrollDirection: Axis.vertical,
        controller: _controller.pageController,
        onPageChanged: _controller.onChangeIndexPage,
        // physics: const NeverScrollableScrollPhysics(),
        // physics: _model.isCurrentStoryInit ? null : const NeverScrollableScrollPhysics(),
        // allowImplicitScrolling: true,
        children: [
          ..._controller.storiesControllers.map((e) => StoryVideoScreen(controller: e, autoInitAndStop: false,)),
        ],
      ),
    );

  }

  Center buildLoadingScreen() {
    return const Center(
        child: SizedBox(
      height: 100,
      child: Column(
        children: [
          Text("loading more data"),
          SizedBox(height: 20),
          CircularProgressIndicator(),
        ],
      ),
    ));
  }
}
