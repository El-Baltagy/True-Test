// ignore_for_file: avoid_print

import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/data/webservices/api_constants.dart';

import '../../models/banner_response_model.dart';

class AddAdsProductService {
  static Future<Either<Failure, BannerResponseModel>> addAdsProductUser(BuildContext context, String link, File image) async {
    String fileName = image.path.split('/').last;

    var fromData = FormData.fromMap({
      "link": link,
      "image": await MultipartFile.fromFile(image.path, filename: fileName),
    });

    return await handleResponse(
      endPoint: ApiConstants.addAdsProduct,
      asObject: (e) => BannerResponseModel.fromJson(e),
      method: DioMethod.post,
      data: fromData,
    );
  }
}
