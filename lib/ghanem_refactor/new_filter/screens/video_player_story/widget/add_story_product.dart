import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:chewie/chewie.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_state.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/dio_helper_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/widget/alert_delete_story.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:video_player/video_player.dart';

import '../../../../../app/helpers/dio_helper.dart';
import '../../../../../app/utils/app_palette.dart';
import '../../../../../app/utils/dimensions.dart';
import '../../../../../modules/app_layout/views/app_layout.dart';
import '../../../../../modules/puplic/widgets/custom_button.dart';
import '../../../../business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import '../../../widgets/add_video_product_widget.dart';
import '../../../widgets/dialouge.dart';
import '../../../widgets/single_select_with_input.dart';
import '../data/cubit/story_cubit/story_cubit.dart';
import '../data/model/my_product_without_story_model.dart';

class AddStoryScreen extends StatefulWidget {
  const AddStoryScreen({super.key, this.title, this.productId});
  final String? title, productId;

  @override
  State<AddStoryScreen> createState() => _AddStoryScreenState();
}

class _AddStoryScreenState extends State<AddStoryScreen> {
  File? videoFile;

  VideoPlayerController? videoPlayerController;
  ChewieController? chewieController;
  bool isLoadingVideo = false;

  initializeVideoController() {
    videoPlayerController = VideoPlayerController.asset('');
    videoPlayerController?.initialize();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('productId productId ${widget.productId}');
    print('productId productId ${widget.title}');
    if (StoryCubit.get(context).myProductWithoutStoryResponseListModel == null) {
      storyCubit.allProductNoStory(page: 1);
    }

    // if (widget.title!=null) {
    //   WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
    //     if (MyProductV2Cubit.get(context).myProducts == null){
    //          myProductV2Cubit.geMyProductsData(page: 1);
    //     }
     //   });
    // }
    // _productId = ValueNotifier<int?>(int.tryParse(widget.productId ?? ""));
    _initId = ValueNotifier<int?>(
        // widget.productId  ==null?nul
    widget.productId == null ? null : storyCubit.myProductWithoutStoryResponseListModel?.indexWhere((element) => element.id.toString() == widget.productId));
    initializeVideoController();
  }

  String? drobDownFabricId;

  @override
  void dispose() {
    // TODO: implement dispose
    storyCubit.refresh();
    videoPlayerController?.pause();
    videoPlayerController?.dispose();
    _initId.dispose();
    super.dispose();
  }

  // MyProductV2Cubit myProductV2Cubit = MyProductV2Cubit.get(navigatorKey.currentState!.context);
  StoryCubit storyCubit = StoryCubit.get(navigatorKey.currentState!.context);

  late ValueNotifier<int?> _initId;

  int initialValForProductOrShop = 0;



  backScreen({bool? result}) {
    // final state = StoryCubit.get(navigatorKey.currentState!.context).state;

    print('storyCubit.isUploadVideoStory ${storyCubit.isUploadVideoStory}');

    storyCubit.myProductWithoutStoryResponseListModel = null;
    videoPlayerController?.pause();

    if (result == true) {
      navigateAndFinish(widget: const AppLayout());
    } else {
      Navigator.pop(context);
    }
    // setState(() {});
  }


  // if (state.defaultResponse?.success==true) {
  // Dialouges.customFlutterToast(LocaleKeys.storyAddedSuccess.tr());
  // // storyCubit.resetStories();
  // backScreen(result: true);
  // }else{
  // Dialouges.customFlutterToast(state.defaultResponse!.message);
  // }

  // final ValueNotifier<TextEditingController> notifierTextController=ValueNotifier<TextEditingController> (TextEditingController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  void onTapCancelStory() {
    print('onTapCancelStory onTapCancelStory');
    // videoPlayerController!.pause();
    showDialog<void>(
      context: navigatorKey.currentState!.context,
      builder: (context) {
        return AlertCancelStoryFabric(
          onPressed: () {
            /// cancel request add story video
            storyCubit.cancelToken?.cancel();
            storyCubit.cancelToken = null;

            videoFile = null;
            videoPlayerController = null;
            navigateTo(widget: const AppLayout());
          });
        },);

  }

  @override
  Widget build(BuildContext context) {
    // var stateStory = StoryCubit.get(navigatorKey.currentState!.context).state;
// return SizedBox();
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        if(storyCubit.isUploadVideoStory == true){
          print('isUploadVideoStory isUploadVideoStory');
          onTapCancelStory();
        }else {
          backScreen();
        }

      },
      child: BlocConsumer<StoryCubit, StoryState>(
        listener: (context, state) {
          if (state is ProductStorySuccessfullyState) {
            if (widget.productId!=null) {
              _initId.value=state.myProductWithoutStoryModel! .indexWhere((e) => e.id==int.parse(widget.productId!));///
              // _productId.value=int.parse(widget.productId!);///
            }

          }
          if (state is AddStorySuccessfullyState) {
            if (state.defaultResponse?.success == true) {
              Dialouges.customFlutterToast(LocaleKeys.storyAddedSuccess.tr());
              // storyCubit.resetStories();
              storyCubit.myProductWithoutStoryResponseListModel = null;
              videoPlayerController?.pause();
              navigateAndFinish(widget: const AppLayout());
            } else {
              Dialouges.customFlutterToast(state.defaultResponse!.message);
            }
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColor.primary,
              elevation: 0,
              centerTitle: true,
              title: InkWell(
                onTap: () {
                  print(widget.productId);
                  print(_list(storyCubit.myProductWithoutStoryResponseListModel!).map((e) => e.id).toList().toString());
                },
                child: SizedBox(
                  child: AutoSizeText(
                    LocaleKeys.addStory.tr(),
                    // LocaleKeys.addStory.tr(),
                    maxFontSize: 17,
                    minFontSize: 12,
                    maxLines: 1,
                    style: const TextStyle(color: AppColor.white),
                  ),
                ),
              ),
              leading: IconButton(onPressed: (){
                if(storyCubit.isUploadVideoStory == true){
                  onTapCancelStory();
                }else {
                  backScreen();
                }
              }, icon: const Icon(Icons.arrow_back)),
            ),
            body: SafeArea(
                child: Form(
              key: _formKey,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                /// drop down user type

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 0.w).copyWith(top: 20.h),
                  child: BlocBuilder<MyProductV2Cubit, MyProductV2State>(
                    builder: (context, state) {
                      return storyCubit.myProductWithoutStoryResponseListModel == null
                          ? const Center(
                              child: CircularProgressIndicator(color: AppColor.primary),
                            )
                          : storyCubit.myProductWithoutStoryResponseListModel?.isEmpty == true
                              ?  Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(LocaleKeys.notFoundProduct.tr()),
                              )
                              : Padding(
                                padding:  EdgeInsets.symmetric(horizontal: 20.w),
                                child: TxtControllerWithSingleSelectPopUpMenu(
                                  enableTextInput: widget.productId==null,
                                    hintText: LocaleKeys.nameProduct.tr(),
                                    notifierInt: _initId,

                                    dropDownList: List.generate(
                                        _list(storyCubit.myProductWithoutStoryResponseListModel!).length, (index) =>
                                    _list(storyCubit.myProductWithoutStoryResponseListModel!)[index].name)),
                              );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w).copyWith(top: 20.h),
                  child: Text(LocaleKeys.chooseVideo.tr()),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.h),
                  child: AddVideoProductWidget(
                    videoFile: videoFile,
                    filePicked: (p0) {
                      if (p0 != null) {
                        videoFile = File(p0.path);
                        videoPlayerController = VideoPlayerController.file(videoFile!)
                          ..initialize().then((_) {
                            Future.wait([
                              videoPlayerController!.play(),
                              videoPlayerController!.setLooping(true),
                            ]).whenComplete(() => setState(() {}));
                          });
                      }
                    },
                    videoPlayerController: videoPlayerController,
                    onTapDeleteImage: () {
                      if(storyCubit.isUploadVideoStory == true){
                        print('isUploadVideoStory isUploadVideoStory');
                        onTapCancelStory();
                      }else {
                        videoFile = null;
                        videoPlayerController?.dispose();
                        videoPlayerController = null;
                        // backScreen();
                      }
                      setState(() {});
                    },
                  ),
                ),
                const Spacer(),
                BlocBuilder<StoryCubit, StoryState>(
                  builder: (context, state) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        state is AddStoryLoadingState
                            ? const CircularProgressIndicator(
                                color: AppColor.primary,
                              )
                            : ValueListenableBuilder(
                                valueListenable: _initId,
                                builder: (context, fabricIndex, child) => Container(
                                  padding: EdgeInsets.only(
                                    right: Dimensions.paddingSizeExtraSmall,
                                    left: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  child: CustomButton(
                                    buttonText: LocaleKeys.save.tr(),
                                    onPressed: () async {
                                      if (videoFile != null) {
                                        if (fabricIndex == null) return await ToastManager.warning(LocaleKeys.chooseProductStory.tr());
                                        videoPlayerController?.pause();
                                        StoryCubit.get(context)
                                            .addVideoStory(video: videoFile!,
                                            productId: storyCubit.myProductWithoutStoryResponseListModel![fabricIndex].id.toString());
                                      } else {
                                        await ToastManager.warning(LocaleKeys.chooseVideoStory.tr());
                                      }
                                    },
                                    height: 48.h,
                                    fontSize: Dimensions.fontSizeLarge,
                                  ),
                                ),
                              )
                      ],
                    );
                  },
                ),
                const Spacer()
              ]),
            )),
          );
        },
      ),
    );
  }

  List<AddStoryData> _list(List<MyProductWithoutStoryResponseModel> apiList) => List.generate(apiList.length, (index) {
        print('List.generate List.generate ${apiList[0].name}');
        return AddStoryData(id: apiList[index].id!, name: apiList[index].name!);
      });
}

class AddStoryData {
  final String name;

  final int id;

  AddStoryData({
    required this.id,
    required this.name,
  });
}
