import 'package:json_annotation/json_annotation.dart';

part 'shared_model.g.dart';

@JsonSerializable()
class SharedVM {
  SharedVM({this.success, this.data, this.message});

  final bool? success;
  final dynamic data;
  final String? message;
  factory SharedVM.fromJson(Map<String, dynamic> json) => _$SharedVMFromJson(json);

  Map<String, dynamic> toJson() => _$SharedVMToJson(this);
}