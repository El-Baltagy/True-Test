import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/app/utils/images.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/video_player_controller.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_history_screen/story_history_view.dart';import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/widget/story_video_player_options_widget/story_video_player_options.dart';
import 'package:video_player/video_player.dart';

import '../../../../../app/services/shared_methods.dart';
import '../../../../../app/utils/app_palette.dart';
import '../../../../../app/utils/components.dart';
import '../../../../../main.dart';
import '../../../../../modules/stories/views/story_history/story_history_view.dart';
import '../../../../../translations/locale_keys.g.dart';
import '../../../widgets/custom_image_widget.dart';
import '../../../widgets/ticker_widget.dart';
import '../widget/add_story_product.dart';

class StoryVideoEmptyScreen extends StatefulWidget {
  const StoryVideoEmptyScreen({super.key });


  @override
  State<StoryVideoEmptyScreen> createState() => _StoryVideoEmptyScreenState();
}

class _StoryVideoEmptyScreenState extends State<StoryVideoEmptyScreen> {

  void backScreen() {
    Navigator.pop(navigatorKey.currentState!.context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: AppColor.primary,
          child: Row(
            children: [
              IconButton(onPressed:Navigator.canPop(context)? backScreen:null, icon:   Icon(Icons.arrow_back,
              color:!Navigator.canPop(context)? Colors.transparent: AppColor.white,
              )),
              Spacer(),
              SizedBox(
                child: AutoSizeText(
                  LocaleKeys.story.tr(),
                  maxFontSize: 17,
                  minFontSize: 12,
                  maxLines: 1,
                  style: const TextStyle(color: AppColor.white),
                ),
              ),
              Spacer(),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    buildAddHistoryStoryWidget(
                      nameIcon: Icons.add,
                      onTap: () => onTapAddStory(),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    buildAddHistoryStoryWidget(nameIcon: Icons.history, onTap: () => onTapHistoryStory()),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        body()
      ],
    );

  }

  InkWell buildAddHistoryStoryWidget({required IconData nameIcon, void Function()? onTap}) {
    return InkWell(onTap: onTap, child: Icon(nameIcon, color: Colors.white, size: 30));
  }

  Widget body() {
    return Padding(
      padding: EdgeInsets.only(top:  MediaQuery.of(context).size.height*0.3, left: 10.w, right: 10.w),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        CustomImageWidget(
            nameImage: Images.storyEmptyImage,
            typeImage: "svg",
            height: 200.h,
            width: 200.w),
        SizedBox(height: 15.h,),
        Text(
          LocaleKeys.storyEmpty.tr(),
          maxLines: 1,
          style: TextStyle(color: AppColor.black, fontSize: 15.sp),
        ),
      ]),
    );
  }

  Container buildAddStoryWidget() {
    return Container(
      height: 45.h,
      width: 100.w,
      decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(10.r)),
      child: InkWell(
        onTap: () => onTapAddStory(),
        child: Center(
          child: TickerWidget(
            txt: LocaleKeys.addStory.tr(),
            fontSize: 14,
            textStyle: const TextStyle(color: AppColor.white, overflow: TextOverflow.ellipsis, fontWeight: FontWeight.normal),
          ),
        ),
      ),
    );
  }

  void onTapAddStory() {
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
    } else {

      navigateTo(widget: const AddStoryScreen( ));
    }
  }

  void onTapHistoryStory() {
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
    } else {
      navigateTo(context: context, widget: const StoryHistory());
    }

  }
}
