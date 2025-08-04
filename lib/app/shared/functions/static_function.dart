
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_video_single_screen/story_video_single_screen.dart';

import '../../../ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import '../../../ghanem_refactor/new_filter/screens/user_products_screen/user_products_screen.dart';
import '../../../ghanem_refactor/new_filter/screens/video_player_story/data/model/share_video_story_data_model.dart';
import '../../../main.dart';
import '../../../modules/app_layout/views/app_layout.dart';

class StaticFunction {

  /// handle Link Data
  static void handleLinkData(PendingDynamicLinkData data) {
    print('user id nameProduct nameProduct nameProduct');
    final Uri uri = data.link;
    final queryParams = uri.queryParameters;
    if (queryParams.isNotEmpty) {
      String? nameProduct = queryParams["name"];
      print('user id nameProduct nameProduct nameProduct');
      print(nameProduct);
      // print(nameProduct);

      if (nameProduct!.contains('NameUser')) {
        String? productId = queryParams["id"];
        String? userId = queryParams["user_id"];
        Navigator.of(navigatorKey.currentState!.context).push(MaterialPageRoute(builder: (context) => UserProductsScreen(productId: userId)));
        // verify the username is parsed correctly
        print("My users productId is: $productId");
        print("My users username is: $userId");
      }  else if (nameProduct.contains('NameProduct')) {
        String? productId = queryParams["id"];

        Navigator.of(navigatorKey.currentState!.context).push(MaterialPageRoute(
          builder: (context) => ProductDetailsScreenV2(
            // product: ProductModel(),
            productId: productId,
          ),
        ));
        // verify the username is parsed correctly
        print("My users username is: $nameProduct");
      }else if (nameProduct.contains('videoStoryScreen')) {

        Navigator.of(navigatorKey.currentState!.context).push(MaterialPageRoute(
          builder: (context) => StoryVideoSingleScreen(
            // product: ProductModel(),
            storyDataModel: ShareVideoStoryDataModel(
                productId: queryParams["productId"],
                storyId: queryParams["storyId"],
                videoPath: queryParams["videoPath"],
                userId: int.parse(queryParams["userId"] ?? ""),
                productName: queryParams["productName"],
                storyIsLike: bool.tryParse(queryParams["storyIsLike"]!),
                storyLikeNumberViews: int.tryParse(queryParams["storyLikeNumberViews"]!),
                storyNumberViews: queryParams["storyNumberViews"]),
                isShareStory: true,
          ),
        ));
        // verify the username is parsed correctly
        print("My users videoStoryScreen is: ${queryParams["productId"]}");
        print("My users videoStoryScreen is: ${queryParams["videoPath"]}");
        print("My users videoStoryScreen is: ${queryParams["productName"]}");
      }else {
        Navigator.of(navigatorKey.currentState!.context).push(MaterialPageRoute(
          builder: (context) => const AppLayout(),
        ));
      }
    }
  }

  static Future<bool> fetchLinkData() async {
    // FirebaseDynamicLinks.getInitialLInk does a call to firebase to get us the real link because we have shortened it.
    PendingDynamicLinkData? link = await FirebaseDynamicLinks.instance.getInitialLink();
    print('link link link $link');
    // This link may exist if the app was opened fresh so we'll want to handle it the same way onLink will.
    if (link != null) handleLinkData(link);
    FirebaseDynamicLinks.instance.onLink.listen((event) => handleLinkData(event));
    return link != null;
  }

  static bool isShowStoryVideo ({required bool emptyStory,required bool isMeOwnerThisStory}){

    // print('emptyStory emptyStory $isMeOwnerThisStory');
    if(emptyStory == true && isMeOwnerThisStory == true){
      return true;
    }else if(emptyStory == true && isMeOwnerThisStory == false){
      return false;
    }else if(emptyStory == false && loginResponse.isNotHaveToken){
      return true;
    }
    return true;

  }
}