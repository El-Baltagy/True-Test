import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/data/models/show_details_product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/home/MyProductUserModel.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/share_video_story_data_model.dart';
import 'package:shop/main.dart';

import '../../ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import '../../ghanem_refactor/new_filter/screens/user_products_screen/user_products_screen.dart';
import '../../modules/app_layout/views/app_layout.dart';

class FirebaseDynamicLinkService {
  static Future<Uri> createDynamicLinkProduct({required int id, required String img}) async {
    print('createDynamicLinkProduct $id  $img');
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      // This should match firebase but without the username query param
      uriPrefix: 'https://zypernmarket.page.link',
      // This can be whatever you want for the uri, https://yourapp.com/groupinvite?username=$userName
      link: Uri.parse('https://zypernmarket.page.link/products?id=$id&name=NameProduct'),
      androidParameters: const AndroidParameters(
        packageName: CloneSettings.packageNameDynamicLinks,
        minimumVersion: 1,
      ),
      iosParameters: const IOSParameters(
        bundleId: CloneSettings.packageNameDynamicLinks,
        minimumVersion: '1',
        appStoreId: '6450666646',
      ),
      socialMetaTagParameters: SocialMetaTagParameters(title: "photo product", imageUrl: Uri.parse(img)),
    );
    // final link = await FirebaseDynamicLinks.instance.buildLink(parameters);
    // final link2 = await FirebaseDynamicLinks.instance.buildShortLink(parameters);
    final ShortDynamicLink shortenedLink = await FirebaseDynamicLinks.instance.buildShortLink(parameters);
    // final ShortDynamicLink shortenedLink = await DynamicLinkParameters.shortenUrl(
    //   link,
    //   DynamicLinkParametersOptions(shortDynamicLinkPathLength: ShortDynamicLinkPathLength.unguessable),
    // );
    return shortenedLink.shortUrl;
  }

  // static Future<Uri> shareVideoStory({required AllStoryVideoResponseModel allStoryVideo}) async {
  //   print('onTapPlayVideo onTapPlayVideo 2 ${allStoryVideo.product?.name}');
  //   print('onTapPlayVideo onTapPlayVideo 2 ${allStoryVideo.videoPath}');
  //   print('onTapPlayVideo onTapPlayVideo 2 ${allStoryVideo.product?.id}');
  //
  //   final DynamicLinkParameters parameters = DynamicLinkParameters(
  //     uriPrefix: 'https://zypernmarket.page.link',
  //
  //     link: Uri.parse('https://zypernmarket.page.link/storyId?${allStoryVideo.id.toString()}&videoPath=${allStoryVideo.videoPath}'
  //         '&productId=${allStoryVideo.product?.name}&productName=${allStoryVideo.product?.id.toString()}'
  //         '&storyIsLike=1' /// todo change to 1 or 0 from api data
  //         '&storyLikeNumberViews=${allStoryVideo.views.toString()}' /// todo change to number like views
  //         '&storyNumberViews=${allStoryVideo.views.toString()}&name=videoStoryScreen'),
  //
  //     androidParameters: const AndroidParameters(packageName: CloneSettings.packageNameDynamicLinks, minimumVersion: 1),
  //     iosParameters: const IOSParameters(bundleId: CloneSettings.packageNameDynamicLinks,
  //         minimumVersion: '1', appStoreId: '6450666646'),
  //   );
  //   final ShortDynamicLink shortenedLink = await FirebaseDynamicLinks.instance.buildShortLink(parameters);
  //
  //   return shortenedLink.shortUrl;
  // }

  // -------------------------- shareDeenClipsClipId --------------------------


  static Future<Uri> shareVideoStory({required ShareVideoStoryDataModel? storyDataModel}) async {

    final DynamicLinkParameters parameters = DynamicLinkParameters(
      uriPrefix: 'https://zypernmarket.page.link',

      link: Uri.parse('https://zypernmarket.page.link/storyId?${storyDataModel?.storyId}&videoPath=${storyDataModel?.videoPath}'
          '&productId=${storyDataModel?.productId}&productName=${storyDataModel?.productName}&userId=${storyDataModel?.userId}'
          '&storyIsLike=${storyDataModel?.storyIsLike}&storyLikeNumberViews=${storyDataModel?.storyLikeNumberViews}'
          '&storyNumberViews=${storyDataModel?.storyNumberViews}&name=videoStoryScreen'),

      androidParameters: const AndroidParameters(packageName: CloneSettings.packageNameDynamicLinks, minimumVersion: 1),
      iosParameters: const IOSParameters(bundleId: CloneSettings.packageNameDynamicLinks,
          minimumVersion: '1', appStoreId: '6450666646'),
    );
    final ShortDynamicLink shortenedLink = await FirebaseDynamicLinks.instance.buildShortLink(parameters);

    return shortenedLink.shortUrl;
  }

  static Future<Uri> createDynamicLinkProduct2({required MyProductUserResponseModel? myProductUserResponseModel}) async {
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      // This should match firebase but without the username query param
      uriPrefix: 'https://zypernmarket.page.link',
      // This can be whatever you want for the uri, https://yourapp.com/groupinvite?username=$userName
      link: Uri.parse('https://zypernmarket.page.link/products?id=${myProductUserResponseModel?.id.toString()}&name=NameProduct'),
      androidParameters: const AndroidParameters(
        packageName: CloneSettings.packageNameDynamicLinks,
        minimumVersion: 1,
      ),
      iosParameters: const IOSParameters(
        bundleId: CloneSettings.packageNameDynamicLinks,
        minimumVersion: '1',
        appStoreId: '6450666646',
      ),
      socialMetaTagParameters: SocialMetaTagParameters(
          title: "photo product", imageUrl: Uri.parse("${myProductUserResponseModel?.images![0].name}")
          // imageUrl: Uri.parse("https://i.ytimg.com/vi/opwGsUHVrNI/maxresdefault.jpg"),
          ),
    );
    // final link = await parameters.buildUrl();
    // final ShortDynamicLink shortenedLink = await DynamicLinkParameters.shortenUrl(
    //   link,
    //   DynamicLinkParametersOptions(shortDynamicLinkPathLength: ShortDynamicLinkPathLength.unguessable),
    // );
    final ShortDynamicLink shortenedLink = await FirebaseDynamicLinks.instance.buildShortLink(parameters);

    return shortenedLink.shortUrl;
  }


  static Future<Uri> createDynamicLinkUser2({
    required String? photo,
    required String? productId,
    required String? userId,
  }) async {
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      // This should match firebase but without the username query param
      uriPrefix: 'https://zypernmarket.page.link',
      // This can be whatever you want for the uri, https://yourapp.com/groupinvite?username=$userName
      link: Uri.parse('https://zypernmarket.page.link/products?id=$productId&user_id=${userId.toString()}&name=NameUser'),
      androidParameters: const AndroidParameters(
        packageName: CloneSettings.packageNameDynamicLinks,
        minimumVersion: 1,
      ),
      iosParameters: const IOSParameters(
        bundleId: CloneSettings.packageNameDynamicLinks,
        minimumVersion: '1',
        appStoreId: '6450666646',
      ),
      socialMetaTagParameters: SocialMetaTagParameters(title: "user photo", imageUrl: Uri.parse("$photo")),
    );
    // final link = await parameters.buildUrl();
    // final ShortDynamicLink shortenedLink = await DynamicLinkParameters.shortenUrl(
    //   link,
    //   DynamicLinkParametersOptions(shortDynamicLinkPathLength: ShortDynamicLinkPathLength.unguessable),
    // );
    final ShortDynamicLink shortenedLink = await FirebaseDynamicLinks.instance.buildShortLink(parameters);

    return shortenedLink.shortUrl;
  }




}
