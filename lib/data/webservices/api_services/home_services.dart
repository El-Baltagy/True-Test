import 'package:dio/dio.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/dio_helper.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/slider_model.dart';
import 'package:shop/data/webservices/api_constants.dart';

mixin HomeServices {
  static Future getMyProductsFromAPI({Map<String, dynamic>? query, String? querySearch}) async {
    return await DioHelper.getData(uri: ApiConstants.myProductUrl, query: query, token: AppLocalStorage.token);
  }


  static Future<SliderModel?> getSlider() async {
    SliderModel? loginModel;
    try {
      Response response = await DioHelper.getData(uri: ApiConstants.slider);

      if (response.statusCode == 200) {
        return SliderModel.fromJson(response.data);
      } else {
        if (response.statusMessage != null)ToastManager.normal(response.statusMessage!);
      }
    } catch (e, s) {
      print("$e$s");
    }
    return loginModel;
  }
}
