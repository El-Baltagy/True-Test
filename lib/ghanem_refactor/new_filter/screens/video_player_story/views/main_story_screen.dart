import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_video_empty_screen.dart';

import '../../../../../app/shared/base_cubit/bse_cubit.dart';
import '../../../../../translations/locale_keys.g.dart';
import '../data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import '../data/model/all_story_video_model.dart';
import 'auto_scroll_story/auto_scroll_story_controller.dart';
import 'auto_scroll_story/auto_scroll_story_screen.dart';

class MainStoryScreen extends StatefulWidget {
  const MainStoryScreen({super.key});

  @override
  State<MainStoryScreen> createState() => _MainStoryScreenState();
}

class _MainStoryScreenState extends State<MainStoryScreen>with WidgetsBindingObserver {
  List<AllStoryVideoResponseModel>? allStoryVideo;
  StoryVideoCubit storyVideoCubit=StoryVideoCubit.get();
  void getStoryVideo() {
    storyVideoCubit.controllerVideo=null;
    storyVideoCubit.allVideoStory(
        onRefreshSuccess: (allStoryVideoList) {
          print('allStoryVideoList ${allStoryVideoList.data?.length}');
          allStoryVideo = allStoryVideoList.data ?? [];
          print('allStoryVideoList allStoryVideoList ${allStoryVideo?.length}');
          print('allStoryVideoList allStoryVideoList ${allStoryVideo?.isEmpty}');
          setState(() {});
          return;
        },
        onLoadMoreSuccess: (allStoryVideoList) => allStoryVideo?.addAll(allStoryVideoList.data ?? []),
        onFailure: (onFailure) {
          print("onFailure onFailuressss ${onFailure.code}");
        },
        paginationMethod: PaginationMethod.refresh);

    print('clipStoryVideo clipStoryVideo ${allStoryVideo?.length}');
  }

  @override
  void initState() {
    // TODO: implement initState

    WidgetsBinding.instance.addObserver(this);
    getStoryVideo();
    super.initState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.inactive) {
      debugPrint(
          '............................................inactive');

      for(int i=0;i<(storyVideoCubit.controllerVideo?.clipsControllers??[]).length;i++ ){
        storyVideoCubit.controllerVideo?.clipsControllers[i].player?.pause();
      }
    } else if (state == AppLifecycleState.resumed) {
      debugPrint(
          '.........................................resumed');
      // storyCubit. toogleVideoPlayPause(pauseOnly: false);
    } else if (state == AppLifecycleState.paused) {
    debugPrint(
          '............................................paused');
    for(int i=0;i<(storyVideoCubit.controllerVideo?.clipsControllers??[]).length;i++ ){
      storyVideoCubit.controllerVideo?.clipsControllers[i].player?.pause();
    }
       // storyCubit. toogleVideoPlayPause(pauseOnly: true);
    } else if (state == AppLifecycleState.detached) {
      for(int i=0;i<(storyVideoCubit.controllerVideo?.clipsControllers??[]).length;i++ ){
        storyVideoCubit.controllerVideo?.clipsControllers[i].player?.pause();
      }
      // storyCubit. toogleVideoPlayPause(pauseOnly: true);
      debugPrint(
          '............................................detached');
    }
    setState(() {});
  }
  @override
  void dispose() {

    for(int i=0;i<(storyVideoCubit.controllerVideo?.clipsControllers??[]).length;i++ ){
      storyVideoCubit.controllerVideo?.clipsControllers[i].player?.pause();
    }
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  // late AutoScrollStoryController controllerVideo= AutoScrollStoryController(allStoryVideo ?? [], initIndex: 0);
  @override
  Widget build(BuildContext context) {
    // super.context()
    return allStoryVideo == null
        ? buildLoading()
        : allStoryVideo?.isEmpty == true
        ? const StoryVideoEmptyScreen()
        : StatefulBuilder(builder: (context, setState) {
          if (storyVideoCubit.controllerVideo==null) {
            storyVideoCubit.initFun( allStoryVideo??[],() {setState((){});});

            return SizedBox();
          }
          return InkWell(
            child: AutoScrollClipScreen(
              controller:storyVideoCubit.controllerVideo!,
            ),
          );
        },);
  }

  Widget buildLoading() => Stack(
    children: [
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Center(child: CircularProgressIndicator(color: AppColor.primary)),
          const SizedBox(height: 10),
          Text(
            "${LocaleKeys.loading.tr()}...",
            style: const TextStyle(color: AppColor.primary, fontSize: 18),
          ),
        ],
      ),
    ],
  );
}
