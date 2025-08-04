import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../app/services/shared_methods.dart';
import '../../../../main.dart';

class UTI {
  UTI._();

  static Widget unFocus({Widget? child}) => InkWell(splashColor: Colors.transparent, onTap: unFocusKeyboard, child: child);

  static Widget defaultUserIcon({double avatarRadios = 15}) => CircleAvatar(
      backgroundColor: const Color(0xffDFDFDF),
      radius: avatarRadios,
      child: const Icon(
        Icons.person,
        color: Colors.white,
        size: 30,
      ));

  static Widget profileImage(String? url, {double radius = 30}) {
    if (url == null || url.isEmpty)
      return CircleAvatar(radius: radius, backgroundColor: Colors.black26, child: Icon(Icons.person, color: Colors.white, size: radius + 8));

    return ClipOval(
      child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.fill,
          width: 40.w,
          height: 40.h,
          errorWidget: (context, url, error) => Icon(Icons.person, color: Colors.white, size: radius),
          placeholder: (context, url) => const SizedBox.shrink()),
    );
  }

  CustomFooter buildCustomFooter() {
    return CustomFooter(
      builder: (BuildContext context, LoadStatus? mode) {
        Widget? body;
        if (mode == LoadStatus.loading) {
          body = const CircularProgressIndicator();
        }

        return SizedBox(
          height: 55.0,
          child: Center(child: body),
        );
      },
    );
  }

  static Widget customFooter2({required bool Function() isLastPage}) {
    return CustomFooter(
      builder: (BuildContext context, LoadStatus? mode) {
        Widget? body;
        if (mode == LoadStatus.loading) {
          body = const CircularProgressIndicator();
        } else if (isLastPage()) {
          return const SizedBox();
          // body = Text(
          //   LocaleKeys.noMoreDataToShow.tr(),
          //   style: const TextStyle(
          //     color: Colors.black54,
          //   ),
          // );
        }

        return SizedBox(
          height: 55.0,
          child: Center(child: body),
        );
      },
    );
  }

  // static Widget footerForLoading({bool noMoreData = false}) => CustomFooter(
  //       loadStyle: LoadStyle.ShowWhenLoading,
  //       builder: (_, __) => SizedBox(
  //           height: 55.0,
  //           child: Center(
  //             child: noMoreData ? Text(LocaleKeys.noMoreDataToShow.tr(), style: const TextStyle(color: Colors.grey)) : const CircularProgressIndicator(),
  //           )),
  //     );

  static Widget cachedImage(String? url, {double? height, double? width, double? radius,bool isImageOval=true}) {
    if (url == null) return ClipRRect(borderRadius: BorderRadius.circular(  radius ?? height??110), child: UTI.noImageProduct(height: height ));
    return isImageOval?ClipOval(
      child: cachedNetworkImage(url.toString(), height, width),
    ):
    cachedNetworkImage(url.toString(), height, width)
    ;
  }

  static CachedNetworkImage cachedNetworkImage(String url, double? height, double? width) {
    return CachedNetworkImage(
      placeholder: (_, __) => placeHolderImage(),
      errorWidget: (_, __, ___) => UTI.noImageProduct(),
      imageUrl: url,
      height: height,
      width: width,
      fit: BoxFit.fill,
    );
  }

  static Widget placeHolderImage() => Image.asset('assets/images/gif/loading_log.gif');

  static Widget noImageProduct({double? width, double? height}) => Image.asset('assets/images/logo.jpeg', width: width, height: height);

  static Widget noImagePerson({double? width, double? height}) => Image.asset('assets/images/logo.jpeg', width: width, height: height);

  static Widget iconInAppBar(String svg) => Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.0), color: Colors.white),
        padding: EdgeInsets.symmetric(
          vertical: Dimensions.paddingSize,
          horizontal: Dimensions.paddingSizeDefault,
        ),
        child: SvgPicture.asset(svg, width: 20, height: 20, color: AppColor.primary),
        // child:test(svg),
      );

  static Widget loading() => SizedBox(
// color: Colors.redAccent,
        width: 80.h,
        height: 80.h,
        // child: const Center(child: CircularProgressIndicator()),
        child: Center(child: Lottie.asset("assets/lottie/loading_2.json", fit: BoxFit.fill)),
      ); // todo replace with lotti
}
