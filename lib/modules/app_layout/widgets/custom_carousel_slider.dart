import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/extensions/context_get_x.dart';
 import 'package:shop/data/models/slider_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/modules/app_layout/cubit/app_layout_cubit/app_layout_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomCarouselSlider extends StatefulWidget {
  const CustomCarouselSlider({super.key, required this.sliderResponseModel, required this.height});
  final List<SliderResponseModel>? sliderResponseModel;
  final double height;

  @override
  State<CustomCarouselSlider> createState() => _CustomCarouselSliderState();
}

class _CustomCarouselSliderState extends State<CustomCarouselSlider> {
  String profileImage =
      "https://img.freepik.com/free-vector/cute-gentleman-character-illustration_24877-60133.jpg?t=st=1658505623~exp=1658506223~hmac=3ee77155aae3cea1d1f3d7eccb20aa72617e4dfb894551a6223da59d10b52718&w=740";

  List<String> profileImageList = [
    'assets/images/product_sold.png',
    'assets/images/product_sold.png',
    'assets/images/product_sold.png',
  ];

  _launchURL(url) async {
    await launch(url.toString());
    // if (await canLaunchUrl(Uri.parse(url.toString()))) {
    //   await launchUrl(Uri.parse(url.toString()));
    // } else {
    //   throw 'Could not launch $url';
    // }
  }

  Widget shadowContainer({required Widget child}) => Stack(
        children: [
          child,
          Container(color: Colors.black.withOpacity(.05), height: widget.height),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final stateConnectionInternet = context.watch<AppLayoutCubit>().state;
    return   widget.sliderResponseModel == null
            ? Card(
                color: AppColor.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                child: Container(
                    height: widget.height,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(0),
                    ),
                    child: CarouselSlider(
                        items: profileImageList.map((e) => buildFadeInImage(e)).toList(),
                        options: CarouselOptions(
                          height: widget.height,
                          aspectRatio: 2.0,
                          viewportFraction: 1.1,
                          initialPage: 0,
                          enableInfiniteScroll: true,
                          reverse: false,
                          autoPlay: true,
                          autoPlayInterval: const Duration(seconds: 6),
                          autoPlayAnimationDuration: const Duration(seconds: 1),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          scrollDirection: Axis.horizontal,
                        ))),
              )
            : widget.sliderResponseModel!.isNotEmpty
                ? Card(
                    color: AppColor.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                    child: Container(
                      height: widget.height,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: CarouselSlider(
                          items: widget.sliderResponseModel
                              ?.map((e) => GestureDetector(
                                    onTap: () {
                                      _launchURL(e.link);
                                    },
                                    child: Padding(
                                      // padding: EdgeInsets.symmetric(horizontal: Dimensions.fontSizeExtraSmall),
                                      padding: const EdgeInsets.symmetric(horizontal: 0),
                                      child: ClipRRect(
                                          borderRadius: BorderRadius.circular(0),
                                          // child: buildFadeInImage(e.image?.name??'', false),
                                          child: buildFadeInImage(e.image?.name??'', false)),
                                    ),
                                  ))
                              .toList(),
                          options: CarouselOptions(
                            height: widget.height,
                            aspectRatio: 1.5,
                            viewportFraction: 1,
                            // todo .8
                            initialPage: 1,
                            enableInfiniteScroll: true,
                            reverse: false,
                            autoPlay: true,
                            autoPlayInterval: const Duration(seconds: 6),
                            autoPlayAnimationDuration: const Duration(seconds: 1),

                            autoPlayCurve: Curves.fastOutSlowIn,
                            scrollDirection: Axis.horizontal,
                          )),
                    ),
                  )
                : Card(
                    color: AppColor.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                    child: Container(
                        height: 150.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(0),
                        ),
                        child: CarouselSlider(
                            items: profileImageList
                                .map((e) => ClipRRect(
                                      borderRadius: BorderRadius.circular(0),
                                      child: buildFadeInImage(e),
                                    ))
                                .toList(),
                            options: CarouselOptions(
                              height: 200,
                              aspectRatio: 2.0,
                              viewportFraction: 1.1,
                              initialPage: 0,
                              enableInfiniteScroll: true,
                              reverse: false,
                              autoPlay: true,
                              autoPlayInterval: const Duration(seconds: 6),
                              autoPlayAnimationDuration: const Duration(seconds: 1),
                              autoPlayCurve: Curves.fastOutSlowIn,
                              scrollDirection: Axis.horizontal,
                            ))),
                  );
  }

  Widget buildFadeInImage(String image, [bool isLocal = true]) {
    return shadowContainer(
        child: isLocal
            ? Image.asset(
                image,
                height: widget.height,
                width: context.width,
                fit: BoxFit.fill,
              )
            : CachedNetworkImage(
                imageUrl: image,
                height: widget.height,
                width: context.width,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => UTI.noImageProduct(),
                placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: AppColor.primary)),
              )
        // child: FadeInImage(
        //   image: NetworkImage(image),
        //   height: widget.height,
        //   width: Get.width,
        //   fit: BoxFit.cover,
        //   placeholder: const AssetImage('assets/images/image_not_found.png'),
        //   // placeholder: const AssetImage('assets/images/loader.gif'),
        // ),
        );
  }
}
