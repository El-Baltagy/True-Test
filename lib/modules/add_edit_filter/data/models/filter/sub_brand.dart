import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';

class SubBrandsResponse {
  List<Brandee>? data;

  SubBrandsResponse({this.data});

  SubBrandsResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Brandee>[];
      json['data'].forEach((v) {
        data!.add(Brandee.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

