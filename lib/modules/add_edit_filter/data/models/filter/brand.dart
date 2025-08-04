class BrandsResponse {
  List<Brandee>? data;

  BrandsResponse({this.data});

  BrandsResponse.fromJson(Map<String, dynamic> json) {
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

class Brandee {
  int? id;
  int? categoryId;
  String? name;
  String? modelName;

  Brandee({this.id, this.categoryId, this.name, this.modelName});

  Brandee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryId = json['category_id'];
    name = json['name'];
    modelName = json['model_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['category_id'] = categoryId;
    data['name'] = name;
    data['model_name'] = modelName;
    return data;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is Brandee && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
