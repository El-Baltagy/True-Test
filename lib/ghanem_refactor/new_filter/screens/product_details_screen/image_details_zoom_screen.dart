import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:url_launcher/url_launcher.dart';
 import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

class ImageDetailsZoomScreen extends StatefulWidget {
  final List<String> images ;
  final String phoneNumber, whatsAppNumber, productName;
  final int? userId;

  const ImageDetailsZoomScreen({super.key, required this.images, required this.userId, required this.productName, required this.phoneNumber, required this.whatsAppNumber});

  @override
  _ImageDetailsZoomScreenState createState() => _ImageDetailsZoomScreenState();
}

class _ImageDetailsZoomScreenState extends State<ImageDetailsZoomScreen> {
  String? lottie;
  int countLengthImage = 1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loginResponse = LoginModel().fromString(CacheHelper.getData(key: "loginResponse"));
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Expanded(
              flex: 1,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$countLengthImage',
                            style: TextStyle(
                              color: AppColor.white,
                              fontFamily: Fonts.poppins,
                              fontWeight: FontWeight.w300,
                              fontSize: Dimensions.fontSizeExtraExtraLarge,
                            ),
                          ),
                          SizedBox(width:2.w),
                          Text(
                            '/',
                            style: TextStyle(
                              color: AppColor.white,
                              fontFamily: Fonts.poppins,
                              fontWeight: FontWeight.w300,
                              fontSize: Dimensions.fontSizeExtraExtraLarge,
                            ),
                          ),
                          SizedBox(width:2.w),
                          Text(
                            '${widget.images.length}',
                            style: TextStyle(
                              color: AppColor.white,
                              fontFamily: Fonts.poppins,
                              fontWeight: FontWeight.w300,
                              fontSize: Dimensions.fontSizeExtraExtraLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                   if(false) Expanded(
                      child: Text(
                        widget.productName,
                        style: TextStyle(
                          color: AppColor.white,
                          fontFamily: Fonts.poppins,
                          fontWeight: FontWeight.w300,
                          fontSize: Dimensions.fontSizeLarge,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            child: const Icon(Icons.cancel_outlined, color: AppColor.white, size: 25),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 200.h,
                child: PhotoViewGallery.builder(
                  onPageChanged: (page) {
                    setState(() {
                      print('page $page');
                      countLengthImage = page + 1;
                      print('page current $countLengthImage');
                    });
                  },
                  itemCount: widget.images.length,

                  builder: (context, index) {
                    return PhotoViewGalleryPageOptions(
                      imageProvider: NetworkImage(
                        widget.images[index],
                      ),
                      // Contained = the smallest possible size to fit one dimension of the screen
                      minScale: PhotoViewComputedScale.contained * 0.8,
                      // Covered = the smallest possible size to fit the whole screen
                      maxScale: PhotoViewComputedScale.covered * 2,
                    );
                  },
                  scrollPhysics: const BouncingScrollPhysics(),
                  // Set the background color to the "classic white"
                  backgroundDecoration: BoxDecoration(
                    // color: Theme.of(context).canvasColor,
                    color: Colors.black
                  ),
                  scrollDirection: Axis.horizontal,
                  loadingBuilder: (context, event) {
                    return const Center(child: CircularProgressIndicator());
                  },
                  // loadingChild: Center(
                  //   child: CircularProgressIndicator(),
                  // ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  SizedBox(height: 50.h),
                  loginResponse?.user?.id == widget.userId
                      ? Container()
                      : Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            buttonText: LocaleKeys.call.tr(),
                            onPressed: () async {
                              if (AppLocalStorage.token == null) {
                                loginFirstDialog(context);
                              } else {
                                await callNumber(phoneNumber: widget.phoneNumber);
                              }
                            },
                            svgIcon: "assets/images/svg/phoneCall.svg",
                            height: 42.h,
                            fontSize: Dimensions.fontSizeLarge,
                          ),
                        ),
                        if (widget.whatsAppNumber.toString() != 'null') SizedBox(width:10.w),
                        if (widget.whatsAppNumber.toString() != 'null')
                          Expanded(
                            child: CustomButton(
                              buttonText: LocaleKeys.whatsApp.tr(),
                              onPressed: () async {
                                if (AppLocalStorage.token == null) {
                                  loginFirstDialog(context);
                                } else {
                                  print('whatsAppNumber ${widget.whatsAppNumber}');

                                  if ( widget.whatsAppNumber.toString() != 'null') {
                                    //todo here we need country code
                                    launch('https://wa.me/${widget.whatsAppNumber}');
                                    // bool whatsapp =
                                    // await FlutterLaunch.hasApp(name: "whatsapp");
                                    //
                                    //   if (whatsapp) {
                                    //   await FlutterLaunch.launchWhatsapp(
                                    //       phone: "+2${widget.whatsAppNumber}", message: '');
                                    // } else {
                                    //   print("Whatsapp não instalado");
                                    // }
                                  } else {
                                    // AwesomeDialog(
                                    //   context: context,
                                    //   dialogType: DialogType.warning,
                                    //   animType: AnimType.leftSlide,
                                    //   title: LocaleKeys.warning.tr(),
                                    //   desc: LocaleKeys.whatsAppNotFound.tr(),
                                    //   btnOkText: LocaleKeys.ok.tr(),
                                    //   btnCancelText: LocaleKeys.cancel.tr(),
                                    //   btnCancelOnPress: () {},
                                    //   btnOkOnPress: () {},
                                    // ).show();

                                    ToastManager.warning(LocaleKeys.whatsAppNotFound.tr());

                                  }
                                }
                              },
                              svgIcon: "assets/images/svg/icon_whatsapp.svg",
                              height: 42.h,
                              fontSize: Dimensions.fontSizeLarge,
                            ),
                          ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void loginFirstDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) => Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
              alignment: Alignment.bottomCenter,
              insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
              child: CustomDialogWidget(
                msgStyle: const TextStyle(height: 2),
                title: LocaleKeys.youHaveToLoginFirst.tr(),
                msg: LocaleKeys.loginAndSellBuy.tr(),
                titleStyle: const TextStyle(
                  color: Colors.blueGrey,
                  overflow: TextOverflow.ellipsis,
                ),
                actions: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: IconsButton(
                      onPressed: () async {
                        // addProductCubit.deleteProductItem(context,productId: product.id.toString(),isSold: '0');
                        Navigator.pop(context);
                      },
                      text: LocaleKeys.cancel.tr(),
                      // color: Colors.transparent,
                      shape: OutlineInputBorder(borderSide: const BorderSide(color: AppColor.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                      textStyle: const TextStyle(color: Colors.black),
                      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: IconsButton(
                      onPressed: () {
                        //  addProductCubit.deleteProductItem(context,productId: product.id.toString(),isSold: '1');
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LoginScreen()));
                      },
                      text: LocaleKeys.login.tr(),
                      // iconData: Icons.done,
                      color: AppColor.primary,
                      textStyle: const TextStyle(color: Colors.white),
                      shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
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
  }
}
