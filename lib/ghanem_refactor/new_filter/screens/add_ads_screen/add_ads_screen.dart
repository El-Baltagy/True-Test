import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/app/services/compress_file.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
 import 'package:shop/ghanem_refactor/business_logic/add_ads_poduct_cubit/add_ads_product_cubit.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/common_widgets/dialogs/success_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/input_text_form_field.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';
 import '../../../../modules/add_edit_filter/dynamic_widgets/payment/billing_manager.dart';
import '../../../business_logic/home_cubit/home_cubit.dart';
 class AddAdsScreen extends StatefulWidget {
  const AddAdsScreen({super.key});

  @override
  State<AddAdsScreen> createState() => _AddAdsScreenState();
}

class _AddAdsScreenState extends State<AddAdsScreen> {
  TextEditingController addLinkController = TextEditingController();

  List<String> profileImageList = [
    "https://img.freepik.com/free-vector/cute-gentleman-character-illustration_24877-"
        "60133.jpg?t=st=1658505623~exp=1658506223~hmac=3ee77155aae3cea1d1f3d7eccb20aa72617e4dfb894551a6223da59d10b52718&w=740",
  ];

  File? image1;
  String? fileName, lottie;
  List<String>? imagesList;
  List<File> images = [];
  late AddAdsProductCubit addAdsProductCubit = AddAdsProductCubit.get(context);

  @override
  void dispose() {
    // TODO: implement dispose
    notifierLoadingPay.dispose();
    super.dispose();
  }
    ValueNotifier<bool> notifierLoadingPay=ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: BlocConsumer<AddAdsProductCubit, AddAdsProductState>(
        listener: (context, state) {
          if (state is AddAdsProductSuccessfully) {
            HomeCubit.get().getSliderHome();
            if(state.res){
              SuccessAlertDialog.showSuccessDialougeOnAddAds(context,
                title: LocaleKeys.paymentPrompt.tr() .replaceAllMapped( RegExp(r'\\(\d+)'),
                        (match) =>BillingManager.instance.products.
                     firstWhere((e) => e.id==
                        BillingManager.instance.allPackages!.data!.firstWhere((e) => e.id==7).googlePayId).price  ),
                height: 260.h,
                txtButton1:  LocaleKeys.payNow.tr(),
                txtButton2:  LocaleKeys.payLater.tr(),
                isLoadingPay:notifierLoadingPay ,
                  onTapButton2:(){
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) => const AppLayout(index: 0),
                    ));
                  },
                onTapButton1: () async {
                  notifierLoadingPay .value=true;
                  await BillingManager.instance.pay(
                    packageId: 7 ,
                    productID:state.r .data!.id.toString() ,
                    callBackAction:(p0) async {

                      if(p0&&notifierLoadingPay .value){
                        SuccessAlertDialog.showSuccessDialougeOnAddAds(context,
                            title: LocaleKeys.adsDone.tr(), txtButton1: LocaleKeys.done.tr(), imageUrl: "assets/images/svg/addProduct.svg",
                            onTapButton1: () {
                              HomeCubit.get(context).getSliderHome();
                              Navigator.of(context).pushReplacement(MaterialPageRoute(
                                builder: (context) => const AppLayout(index: 0),
                              ));
                            } );
                      }
                      notifierLoadingPay .value=false;

                    },
                  ) ;
                  // ).whenComplete(() => notifierLoadingPay .value=false);

                },

              );

            }

          } else if (state is AddAdsProductFailure) {
            if (state.message != null)  ToastManager.normal(state.message!);
          }
        },
        builder: (context, state) {

          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12) ,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       InkWell(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            // color: Colors.white,
                          )),
                      Text(
                        LocaleKeys.addAds.tr(),
                        style: TextStyle( fontSize: 18.sp),
                      ),
                      SizedBox()
                    ],
                  ),
                ),
                SizedBox(
                  height: 225.h,
                  width: MediaQuery.of(context).size.width,
                  child: Swiper(
                    itemBuilder: (BuildContext context, int index) {
                      return image1 != null
                          ? Image.file(
                              image1!,
                              fit: BoxFit.cover,
                              height: 170.h,
                              width: MediaQuery.of(context).size.width,
                            )
                          : Container(
                              height: 195.h,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                image: DecorationImage(
                                    image: CachedNetworkImageProvider(
                                      profileImageList[index],
                                    ),
                                    fit: BoxFit.fill),
                              ),
                            );
                    },
                    itemCount: profileImageList.length,
                    pagination: SwiperPagination(
                      builder: DotSwiperPaginationBuilder(
                          color: AppColor.grey.withOpacity(0.7), activeColor: AppColor.primary, activeSize: 13.0, size: 9.0),
                      alignment: Alignment.bottomCenter,
                    ),
                    viewportFraction: 1,
                    scale: 0.9,
                    autoplay: true,
                    allowImplicitScrolling: true,
                    autoplayDelay: 3000,
                    duration: 600,
                    curve: Curves.easeIn,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    children: [
                      SizedBox(height: 15.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomButton(
                            height: 65,
                            width: 65,
                            icon: Icons.add_a_photo_rounded,
                            onPressed: () async {
                              showDialog(
                                  context: context,
                                  builder: (context) => Dialog(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                                        alignment: Alignment.bottomCenter,
                                        insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
                                        child: CustomDialogWidget(
                                          msgStyle: const TextStyle(height: 2),
                                          //   title: LocaleKeys.chosePhotoWith.tr(),
                                          titleStyle: const TextStyle(
                                            color: Colors.blueGrey,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          actions: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
                                              child: IconsButton(
                                                onPressed: () async {
                                                  try {
                                                    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
                                                    if (image == null) return;
                                                    final iamgeTempoary = File(image.path);
                                                    setState(() => image1 = iamgeTempoary);
                                                    // addProductCubit.updateImageProduct(context, stateProductDetails.myFavoriteResponseModel![0].id.toString(), image1!);
                                                  } on PlatformException catch (e) {
                                                    if (kDebugMode) {
                                                      print(e);
                                                    }
                                                  }
                                                  Navigator.pop(context);
                                                },
                                                text: LocaleKeys.gallery.tr(),
                                                // color: Colors.transparent,
                                                shape: OutlineInputBorder(
                                                    borderSide: const BorderSide(color: AppColor.black),
                                                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                                                textStyle: const TextStyle(color: Colors.black),
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
                                              child: IconsButton(
                                                onPressed: () async {
                                                  try {
                                                    final image = await ImagePicker().pickImage(source: ImageSource.camera);
                                                    if (image == null) return;
                                                    final iamgeTempoary = File(image.path);
                                                    setState(() => image1 = iamgeTempoary);
                                                    // addProductCubit.updateImageProduct(context, stateProductDetails.myFavoriteResponseModel![0].id.toString(), image1!);
                                                  } on PlatformException catch (e) {
                                                    if (kDebugMode) {
                                                      print(e);
                                                    }
                                                  }
                                                  Navigator.pop(context);
                                                },
                                                text: LocaleKeys.camera.tr(),
                                                // iconData: Icons.done,
                                                color: AppColor.primary,
                                                textStyle: const TextStyle(color: Colors.white),
                                                shape: OutlineInputBorder(
                                                    borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                                                // iconColor: Colors.white,
                                              ),
                                            ),
                                          ],
                                          animationBuilder: lottie != null
                                              ? LottieBuilder.asset(
                                                  lottie.toString(),
                                                )
                                              : null,
                                          customView: Dialogs.holder,
                                          color: Colors.white,
                                        ),
                                      ));
                            },
                            buttonText: '',
                          ),
                          SizedBox(width:8.w),
                          Text(
                            LocaleKeys.addImageAds.tr(),
                            style: TextStyle(
                              color: AppColor.black,
                              fontFamily: Fonts.poppins,
                              fontWeight: FontWeight.w300,
                              fontSize: Dimensions.fontSizeLarge,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),
                      InputTextFormField(
                        hintText: LocaleKeys.addLink.tr(),
                        textEditingController: addLinkController,
                        textInputType: TextInputType.url,
                        validator: (val) {
                          // if (val.isEmpty) {
                          //   return LocaleKeys.mustNotEmpty.tr();
                          // }
                        },
                      ),
                      SizedBox(height: 15.h),
                      Row(
                        children: [
                          Text(
                            LocaleKeys.instructions.tr(),
                            style: TextStyle(
                              color: AppColor.black,
                              fontFamily: Fonts.poppins,
                              fontWeight: FontWeight.w500,
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 7,
                            width: 7,
                            child: CircleAvatar(
                              backgroundColor: AppColor.black,
                              radius: 25,
                            ),
                          ),
                          SizedBox(width:5.w),
                          Expanded(
                            child: Text(
                              LocaleKeys.imageMustUpload.tr(),
                              maxLines: 2,
                              style: TextStyle(
                                color: AppColor.black,
                                fontFamily: Fonts.poppins,
                                fontWeight: FontWeight.w300,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7.h),
                      Row(
                        children: [
                          const SizedBox(
                            height: 7,
                            width: 7,
                            child: CircleAvatar(
                              backgroundColor: AppColor.black,
                              radius: 25,
                            ),
                          ),
                          SizedBox(width:5.w),
                          Expanded(
                            child: Text(
                              LocaleKeys.addLinkAdvertisement.tr(),
                              maxLines: 2,
                              style: TextStyle(
                                color: AppColor.black,
                                fontFamily: Fonts.poppins,
                                fontWeight: FontWeight.w300,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7.h),
                      Row(
                        children: [
                          const SizedBox(
                            height: 7,
                            width: 7,
                            child: CircleAvatar(
                              backgroundColor: AppColor.black,
                              radius: 25,
                            ),
                          ),
                          SizedBox(width:5.w),
                          Expanded(
                            child: Text(
                              LocaleKeys.advertisementWillBeAccepted.tr(),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColor.black,
                                fontFamily: Fonts.poppins,
                                fontWeight: FontWeight.w300,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      state is AddAdsProductLoading
                          ? const Center(
                              child: CircularProgressIndicator(),
                            )
                          :
                      Container(
                              padding: EdgeInsets.only(
                                top: Dimensions.paddingSizeExtraMediumLarge,
                                bottom: Dimensions.paddingSizeExtraSmall,
                                right: Dimensions.paddingSizeExtraSmall,
                                left: Dimensions.paddingSizeExtraSmall,
                              ),
                              child: CustomButton(
                                buttonText: LocaleKeys.save.tr(),
                                onPressed: () async {
                                  print('.................................');
                                  bool validURL = Uri.parse(addLinkController.text).isAbsolute;

                                  if (!validURL) {
                                     ToastManager.normal(LocaleKeys.pleaseEnterYourURL.tr());
                                    return;
                                  }
                                  if (image1 != null) {
                                    if (image1 != null) image1 = await CompressImage.compressImage(image1!);
                                    if (mounted) {

                                     await addAdsProductCubit.addAdsProductUser(context, addLinkController.text, image1!);

                                    }
                                  } else {
                                     ToastManager.normal(LocaleKeys.pleaseEnterYourImage.tr());
                                  }
                                },
                                height: 48.h,
                                fontSize: Dimensions.fontSizeLarge,
                              ),
                            ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
            ),
      ));
  }
}
