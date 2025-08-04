import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

Future<ButtonCameraType> showPopupChoseCameraOrGalary(BuildContext context,{bool isImage=true}) async{
  return await showModalBottomSheet(
    backgroundColor: Colors.transparent,
    context: context,
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Colors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 30, top: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _onButtonPopUp(ButtonCameraType.gallery, context,isImage),
                _onButtonPopUp(ButtonCameraType.camera, context,isImage),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _onButtonPopUp(ButtonCameraType type,BuildContext context,bool isImage) => InkWell(
      onTap: () {
        Navigator.of(context).pop(type);
      },
      child: Container(
        height: 40,
        width: context.width * .35,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: AppColor.primary),
          color: type.info(isImage).clr,
        ),
        // child: const Center(child: Text("camera")),
        child: Center(child: Text(type.info(isImage).title, style: TextStyle(color: type.info(isImage).textClr))),
      ),
    );

enum ButtonCameraType { camera, gallery }

class ButtonCameraInfo {
  String title;
  Color? clr, textClr;

  ButtonCameraInfo(this.title, this.clr, this.textClr);
}

extension ButtonCameraTypeEx on ButtonCameraType {
  ButtonCameraInfo info(bool isImage) {
    switch (this) {
      case ButtonCameraType.camera:
        return ButtonCameraInfo(isImage?LocaleKeys.camera.tr():LocaleKeys.cameraVideo.tr(), AppColor.primary, Colors.white);
      case ButtonCameraType.gallery:
        return ButtonCameraInfo(isImage?LocaleKeys.gallery.tr():LocaleKeys.galleryVideo.tr() , Colors.grey.shade200, null);
    }
  }
}
