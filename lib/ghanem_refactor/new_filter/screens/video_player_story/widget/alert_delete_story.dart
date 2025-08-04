import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/cubit/comment_story_video_cubit/story_video_cubit.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../../modules/puplic/widgets/custom_button.dart';
import '../../../widgets/dialouge.dart';
import '../data/cubit/story_cubit/story_cubit.dart';

class AlertDeleteStoryFabric extends StatefulWidget {
  AlertDeleteStoryFabric({super.key, required this.fabricStoryId});

  String? fabricStoryId;

  @override
  State<AlertDeleteStoryFabric> createState() => _AlertDeleteStoryFabricState();
}

class _AlertDeleteStoryFabricState extends State<AlertDeleteStoryFabric> {
  @override
  Widget build(BuildContext context) {
    var width = context.width * 0.024;
    return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        content: SizedBox(
            height: 110.h,
            width: width * 31,
            child: Padding(
              padding: EdgeInsets.only(top: 15.h),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                Text(
                  LocaleKeys.textAlertDeleteFabricStory.tr(),
                  style: TextStyle(color: Colors.black, fontSize: 15.sp),
                ),
                SizedBox(
                  height: 15.h,
                ),
                BlocConsumer<StoryCubit, StoryState>(
                  listener: (context, state) {
                    if (state is DeleteStorySuccessfullyState) {
                      if (state.defaultResponse?.success == true) {
                        print('DeleteStorySuccessfullyState ${state.defaultResponse?.success}');
                        Dialouges.customFlutterToast(LocaleKeys.storyDeleted.tr());
                        StoryVideoCubit.get(context).allStoryVideoModels = null;
                        navigateAndFinish(
                            widget: const AppLayout(
                          index: 0,
                        ));
                      } else {
                        Navigator.pop(context);
                        Dialouges.customFlutterToast(state.defaultResponse?.message);
                      }
                    }
                  },
                  builder: (context, state) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                        Expanded(
                          child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: state is DeleteStoryLoadingState
                                  ? const Center(
                                      child: CircularProgressIndicator(
                                      color: AppColor.primary,
                                    ))
                                  : CustomButton(
                                      buttonText: LocaleKeys.yes.tr(),
                                      onPressed: () {
                                        print('widget.fabricStoryId ${widget.fabricStoryId}');
                                        StoryCubit.get(context).deleteVideoStory(productId: widget.fabricStoryId ?? "");
                                        setState(() {});
                                      },
                                    )),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: CustomButton(
                                buttonText: LocaleKeys.no.tr(),
                                onPressed: () {
                                  Navigator.pop(context);
                                  setState(() {});
                                },
                                withBorder: true,
                              )),
                        )
                      ]),
                    );
                  },
                ),
                const Spacer(),
              ]),
            )));
  }
}


class AlertCancelStoryFabric extends StatefulWidget {
  const AlertCancelStoryFabric({super.key,required this.onPressed});
  final dynamic Function()? onPressed;

  @override
  State<AlertCancelStoryFabric> createState() => _AlertCancelStoryFabricState();
}

class _AlertCancelStoryFabricState extends State<AlertCancelStoryFabric> {
  @override
  Widget build(BuildContext context) {
    var width = context.width * 0.024;
    return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        content: SizedBox(
            height: 110.h,
            width: width * 31,
            child: Padding(
              padding: EdgeInsets.only(top: 15.h),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      LocaleKeys.textAlertCancelFabricStory.tr(),
                      style: TextStyle(color: Colors.black, fontSize: 15.sp),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                        Expanded(
                          child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: CustomButton(
                                buttonText: LocaleKeys.yes.tr(),
                                onPressed: widget.onPressed,
                              )),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: CustomButton(
                                buttonText: LocaleKeys.no.tr(),
                                onPressed: () {
                                  Navigator.pop(context);
                                  setState(() {});
                                },
                                withBorder: true,
                              )),
                        )
                      ]),
                    ),
                  ]),
            )));
  }
}
