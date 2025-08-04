import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/shared/base_cubit/bse_cubit.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/main_story_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_video_empty_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_video_screen.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/stories/views/story_history/story_history_view.dart';
import 'package:shop/modules/stories/views/story_home/home_story.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../../../app/helpers/custom_toast.dart';
import '../data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import '../video_player_controller.dart';
import '../views/auto_scroll_story/auto_scroll_story_controller.dart';
import '../views/auto_scroll_story/auto_scroll_story_screen.dart';
import '../../../widgets/dialouge.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_history_screen/story_history_view.dart';

enum StoryButtonType { history, story }

class StoryButtonHomeWidget extends StatefulWidget {
  final StoryButtonHomeController? controller;

  const StoryButtonHomeWidget({super.key, this.controller});

  @override
  State<StoryButtonHomeWidget> createState() => _StoryButtonHomeWidgetState();
}

class _StoryButtonHomeWidgetState extends State<StoryButtonHomeWidget> {
  @override
  Widget build(BuildContext context) => buildButtonAdd();
  late final StoryButtonHomeController controller = widget.controller ?? StoryButtonHomeController();

  @override
  void initState() {
    controller.addListener(() {
      if (mounted) setState(() {});
    });
    super.initState();
  }

  Widget buildButtonAdd() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FloatingActionButton(
              heroTag: "StoryButtonHomeWidget",
              mini: CloneSettings.miniFloatingActionButton,
              backgroundColor: AppColor.primary,
              onPressed: controller.onTapStory,
              // onPressed: controller.onTapShowMore,
              child: const Icon(Icons.play_circle),
            ),
            const SizedBox(height: 33),
          ],
        ),
      ),
    );
  }
}

class StoryButtonHomeController extends ChangeNotifier {
  final Function(bool isShow)? onChange;
  bool isShowButtons = false;

  StoryButtonHomeController({this.onChange});

  // ============= voids =============

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    isScreenExist = false;
  }
  void onTapHistory() => _onTap(type: StoryButtonType.history);

  void onTapStory() => _onTap(type: StoryButtonType.story);

  bool isScreenExist = true;
  bool callingApi = false;




  Widget   _onTap({required StoryButtonType type}) {

     if (type == StoryButtonType.story) return  MainStoryScreen();
       if (type == StoryButtonType.history) navigateTo(context: navigatorKey.currentContext!, widget: const StoryHistory());

return SizedBox();
  }

  void onTapShowMore() {
    isShowButtons = !isShowButtons;
    notifyListeners();
    if (onChange != null) onChange!(isShowButtons);
  }

  void hideButtons() {
    if(isShowButtons == false) return;
    isShowButtons = false;
    notifyListeners();
    if (onChange != null) onChange!(isShowButtons);
  }
}
