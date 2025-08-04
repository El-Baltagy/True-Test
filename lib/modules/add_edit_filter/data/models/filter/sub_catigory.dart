class SubCategoryResponse {
  List<SubCategory>? data;

  SubCategoryResponse({this.data});

  SubCategoryResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SubCategory>[];
      json['data'].forEach((v) {
        data!.add(SubCategory.fromJson(v));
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

class SubCategory {
  int? id;
  String? name;
  int? isParent;
  int? parentID;

  SubCategory({this.id, this.name, this.isParent, this.parentID});

  SubCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    isParent = json['isParent'];
    parentID = json['parentID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['isParent'] = isParent;
    data['parentID'] = parentID;
    return data;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is SubCategory && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}