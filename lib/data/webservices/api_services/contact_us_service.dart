
import 'package:dio/dio.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/dio_helper.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/response_user_model.dart';
import 'package:shop/data/webservices/api_constants.dart';

class ContactUsService {

  static Future<ResponseModel?> setContactUserData(
      String name, String email,String message) async {
    var x={
      'name': name,
      'email': email,
      'message': message,
    };
    ResponseModel? responseModel;
    print( x.toString());
    var fromData = FormData.fromMap(x);

    try {
      Response response = await DioHelper.postData(uri: ApiConstants.contactUsUser,data: fromData,token: AppLocalStorage.token);
      return ResponseModel.fromJson(response.data);


    } catch (e,s){
      print("$e$s");
    }
    return responseModel;
  }

}