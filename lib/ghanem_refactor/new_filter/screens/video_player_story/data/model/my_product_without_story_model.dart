import '../../../../../../app/shared/model/base_pagination_response.dart';

class MyProductWithoutStoryModel {
  List<MyProductWithoutStoryResponseModel>? data;
  BasePaginationResponse? meta;

  MyProductWithoutStoryModel(
      {this.data,});

  MyProductWithoutStoryModel.fromJson(Map<String, dynamic> json) {
    meta = json['meta'] != null ? BasePaginationResponse.fromJson(json['meta']) : null;
    if (json['data'] != null) {
      data = <MyProductWithoutStoryResponseModel>[];
      json['data'].forEach((v) {
        data!.add(MyProductWithoutStoryResponseModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class MyProductWithoutStoryResponseModel {
  int? id;
  String? name;

  MyProductWithoutStoryResponseModel({this.id, this.name});

  MyProductWithoutStoryResponseModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
