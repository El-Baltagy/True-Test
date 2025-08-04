

class BannerResponseModel {
  String? type;
  Data? data;

  BannerResponseModel({
    this.type,
    this.data,
  });

  factory BannerResponseModel.fromJson(Map<String, dynamic> json) => BannerResponseModel(
    type: json["type"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );


}

class Data {
  int? id;
  String? text;
  String? link;
  int? isActive;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? packageId;
  String? bannerImagePath;
  Image? image;

  Data({
    this.id,
    this.text,
    this.link,
    this.isActive,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.packageId,
    this.bannerImagePath,
    this.image,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
     isActive: json["is_active"],
     packageId: json["package_id"],
     image: json["image"] == null ? null : Image.fromJson(json["image"]),
  );


}

class Image {

  String? name;

  Image({

    this.name,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(

    name: json["name"],
  );


}
