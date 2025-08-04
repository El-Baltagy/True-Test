import 'package:dio/dio.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/MyFavoriteUserModel.dart';
import 'package:shop/data/models/SubscribeUserModel.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/dio_helper.dart';

import '../api_constants.dart';

class MyFavoriteUserService {
  static Future<MyFavoriteUserModel?> getMyFavoriteUser(favoriteUserId) async {
    MyFavoriteUserModel? myFavoriteUserModel;

    try {
      Response response = await DioHelper.getData(
          uri: '${ApiConstants.myFavoriteUser}/$favoriteUserId/${ApiConstants.subscribersUser}', token: AppLocalStorage.token);

      if (response.statusCode == 200) {
        print('response is ${response.data}');
        return MyFavoriteUserModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        // customFlutterToast(response.data['data']);
      }
    } catch (e, s) {
      print("$e+$s");
    }
    return myFavoriteUserModel;
  }

  static Future<SubscribeUserModel?> setSubscribeUser(favoriteUserId) async {
    SubscribeUserModel? subscribeUserModel;

    try {
      Response response =
          await DioHelper.getData(uri: '${ApiConstants.myFavoriteUser}/$favoriteUserId/${ApiConstants.subscribeUser}', token: AppLocalStorage.token);

      if (response.statusCode == 200) {
        return SubscribeUserModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        ToastManager.normal(response.data['message']);
      }
    } catch (e) {
      print("Error $e");
    }
    return subscribeUserModel;
  }

  static Future<SubscribeUserModel?> deleteSubscribeUser(favoriteUserId) async {
    SubscribeUserModel? subscribeUserModel;

    try {
      Response response = await DioHelper.getData(
          uri: '${ApiConstants.myFavoriteUser}/$favoriteUserId/${ApiConstants.unsubscribeUser}', token: AppLocalStorage.token);

      if (response.statusCode == 200) {
        return SubscribeUserModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        ToastManager.normal(response.data['message']);
      }
    }  catch (e,s) {
      print("$e$s");
    }
    return subscribeUserModel;
  }
}
