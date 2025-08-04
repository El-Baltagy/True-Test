import 'package:cached_network_image/cached_network_image.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/image_details_zoom_screen.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

import '../../../../app/utils/components.dart';
import '../widgets/product_widgets/show_video_widget.dart';

class ProductImagesSlider extends StatelessWidget {
  final List<String> images ;
  final String phoneNumber, whatsAppNumber, productName;
  final String? video;
  final int? userId;

  const ProductImagesSlider(
      {super.key,
        required this.userId,
        required this.video,
        required this.productName, required this.images, required this.phoneNumber, required this.whatsAppNumber});

  @override
  Widget build(BuildContext context) {
    final List<(bool ,String)> imagesList=[
      ...images.map((e) => (true,e)),
      if(video!=null)(false,video!)

    ];
    // List<(bool,String)>
    return Column(
      children: [
        SizedBox(
          height: 230.h,
          width: MediaQuery.of(context).size.width,
          child: Swiper(
            itemBuilder: (BuildContext context, int index) {
              return imagesList[index].$1?GestureDetector(
                onTap: () {

                  // _dialogBuilder(context, images[index]);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ImageDetailsZoomScreen(
                                images: imagesList.map((e) => e.$2).toList(),
                                productName: productName,
                                phoneNumber: phoneNumber,
                                whatsAppNumber: whatsAppNumber,
                                userId: userId,
                              )));
                  // print(images[index]);
                },
                child: Container(
                  height: 200.h,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    image: DecorationImage(
                        image: CachedNetworkImageProvider(
                          imagesList[index].$2,
                        ),
                        fit: BoxFit.cover),
                  ),
                ),
              )
                  :
              InkWell(
                onTap: (){
                 navigateTo(context: context,widget: ShowVideoWidet(
                   videoUrl: imagesList[index].$2,
                 ));
                },
                child: Container(
                  height: 200.h,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: AppColor.primary,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  ),
                  child:  Image.asset("assets/images/circle Play video.png",
                  color: Colors.white,
                    width: 24,
                    height: 24,
                  )
                ),
              )
              ;
            },
            itemCount: imagesList.length,
            pagination: SwiperPagination(
              builder:
                  DotSwiperPaginationBuilder(color: AppColor.grey.withOpacity(0.7), activeColor: AppColor.primary, activeSize: 13.0, size: 9.0),
              alignment: Alignment.bottomCenter,
            ),
            viewportFraction: 1,
            scale: 0.9,
            autoplay: true,

            allowImplicitScrolling: true,
            autoplayDelay: 6000,
            duration: 600,
            curve: Curves.easeIn,
          ),
        ),
        // Positioned(
        //   top: 5,
        //   right: 2,
        //   left: 2,
        //   child: Padding(
        //     padding:  EdgeInsets.symmetric(horizontal: 15.h),
        //     child: Row(
        //       children: [
        //         GestureDetector(
        //           onTap: ()=> navigateReplaceTo(context: context, widget: AppLayout()),
        //           child: Icon(Icons.arrow_back_ios,color: AppPalette.black,size: 25.sp,),
        //         ),
        //         Expanded(
        //           child: Center(
        //             child: AutoSizeText(
        //               productName,
        //               style: Theme.of(context).textTheme.headline2!.copyWith(
        //                   color: AppPalette.black,
        //                   fontWeight: FontWeight.w400,
        //                   fontSize: 15.0),
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
