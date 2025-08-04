
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';

class EditResponse {
  bool? success;
  NewProductDetailsModel? data;
  String? message;

  EditResponse({this.success, this.data, this.message});

  EditResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? NewProductDetailsModel.fromJson(json['data']) : null;
    message = json['message'];
  }


}
