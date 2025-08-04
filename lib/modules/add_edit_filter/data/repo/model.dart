

class PaymentModel {
  bool? success;
  Data? data;
  String? message;

  PaymentModel({
    this.success,
    this.data,
    this.message,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) => PaymentModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    message: json["message"],
  );


}

class Data {
  int  productId, packageId;

  Data({
    required this.productId,
    required this.packageId,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    productId: json["product_id"]??0,
    packageId: json["package_id"]??0,
  );


}
