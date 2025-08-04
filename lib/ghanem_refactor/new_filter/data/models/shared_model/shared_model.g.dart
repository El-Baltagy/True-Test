// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SharedVM _$SharedVMFromJson(Map<String, dynamic> json) => SharedVM(
      success: json['success'] as bool?,
      data: json['data'],
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SharedVMToJson(SharedVM instance) => <String, dynamic>{
      'success': instance.success,
      'data': instance.data,
      'message': instance.message,
    };
