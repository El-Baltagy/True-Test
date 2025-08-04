class CategoriesResponse {
  List<Categoree>? data;

  CategoriesResponse({this.data});

  CategoriesResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Categoree>[];
      json['data'].forEach((v) {
        data!.add(Categoree.fromJson(v));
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

class Categoree {
  int? id;
  String? name;

  String? image;
  String? type;
  int? isParent;
  int? parentID;

  Categoree({this.id, this.name, this.image, this.isParent, this.parentID});

  Categoree.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    // name = '123&4r4r4r4r';
    image = json['image'];
    type = json['type'];
    isParent = json['isParent'];
    parentID = json['parentID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['isParent'] = isParent;
    data['parentID'] = parentID;
    return data;
  }

  @override
  String toString() {
    return 'Categoree{id: $id, name: $name, image: noo, isParent: $isParent, parentID: $parentID}';
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is Categoree && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

extension CategoreeEx on Categoree? {
  // type will be {normal, gift}
  bool showInAdd() => this?.type != "gift";

  String? getName() {
    if(this?.name == null) return null;
    return this!.name!.replaceAll(';', '');
  }
  // String? getName() => '123';
  List<String> getNames() {
    // this?.name = 'wd wd d wdo kwo ; eokfo ekfo ke o ; dwl ldw pl';
    if (this?.name?.isEmpty ?? true) return [];
    return this!.name!.split(";").take(2).toList();
  }
}
