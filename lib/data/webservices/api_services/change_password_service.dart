import 'package:dio/dio.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/dio_helper.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/response_user_model.dart';
import 'package:shop/data/webservices/api_constants.dart';

class ChangePasswordService{

  static Future<ResponseModel?> changePassword(String newPassword,String oldPassword) async {
    ResponseModel? responseModel;
    try {
      Response response = await DioHelper.postData(uri: ApiConstants.changePassword,token: AppLocalStorage.token,
      data: {
        "old_password" : oldPassword,
        "new_password" : newPassword,
      });

      if(response.statusCode == 200){
        ToastManager.success(response.data["message"]);
        return ResponseModel.fromJson(response.data);
      }else if(response.statusCode == 404){
        ToastManager.normal(response.data["message"]);

      }
    }catch(_){
      return null;
    }
    return responseModel;
  }

}