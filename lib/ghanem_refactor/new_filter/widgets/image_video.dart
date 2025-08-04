import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_exif_rotation/flutter_exif_rotation.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shop/translations/locale_keys.g.dart';
// import 'package:video_compress/video_compress.dart';

import '../../../app/utils/dimensions.dart';
import 'choose_image.dart';
import 'dialouge.dart';

abstract class ImageVideoHelper{
  static String renameFile(File? file){
    return file!.path.split('/').last;
  }
  static  ImagePicker? _instance ;
  static ImagePicker _picker()=>_instance??=ImagePicker();
  static Future<void>chooseVideo(context,{required void Function(File?)  filePicked}) async {
    await showDialog(
        context: context,
        builder: (contexts) =>
            Dialog(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                alignment: Alignment.bottomCenter,
                insetPadding: EdgeInsets.symmetric(
                    vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
                child:  ShowDialogChooseImageUser(
                  txtChooseGallery:LocaleKeys.galleryVideo.tr() ,
                    txtChooseCamera:LocaleKeys.cameraVideo.tr() ,
                    onTapImageCamera: () async {
                      await _pickVideo(context,
                      type: "camera",
                    ).then(filePicked);
                    },
                    onTapImageGallery:() async {
                      await  _pickVideo(context,
                        type: "gallery",
                    ).then(filePicked );
                    })
            )
    );
  }


  static Future<File?>_pickVideo(BuildContext context,{required String type,
    bool compressed=false})async{
    Navigator.pop(context);
    print('isGallery isGallery $type');
    final video = await _picker().pickVideo(source:type == "gallery" ? ImageSource.gallery : ImageSource.camera);
    return video!=null?File(video .path):null;
  }





  // static Future<MediaInfo?> compressVideo(File file) async {
  //   try {
  //     await VideoCompress.setLogLevel(0);
  //     return VideoCompress.compressVideo(file.path,
  //       quality: VideoQuality.MediumQuality,
  //       includeAudio: true,);
  //   } catch (e) {
  //     VideoCompress.cancelCompression(); //If any error occurs during compression, the process is stopped.
  //   }
  //   return null;
  // }


  static Future<void> setVideoFullScreen () async {
   await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }
}