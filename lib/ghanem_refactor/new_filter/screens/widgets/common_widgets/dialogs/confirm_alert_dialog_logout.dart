import 'package:flutter/material.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

class ConfirmAlertDialogLogout extends StatelessWidget {
  final String? title;
  final String? msg;
  // String? lottie;
  final String? confirmationButton;
  final String? cancelButton;
  const ConfirmAlertDialogLogout(
      {super.key,
        required this.title,
        this.msg,
        // this.lottie,
        required this.confirmationButton,
        required this.cancelButton});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
      alignment: Alignment.bottomCenter,
      insetPadding: EdgeInsets.symmetric(
          vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
      child: CustomDialogWidget(
        msgStyle: const TextStyle(height: 2),
        title: title,
        msg: msg,
        titleStyle: const TextStyle(
          color: Colors.blueGrey,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          Padding(
            padding:
            EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
            child: IconsButton(
              onPressed: () => Navigator.of(context).pop(false),
              text: cancelButton!,
              // color: Colors.transparent,
              shape: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppColor.black),
                  borderRadius:
                  BorderRadius.circular(Dimensions.radiusDefault)),
              textStyle: const TextStyle(color: Colors.black),
              padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeExtraSmall,
                  vertical: Dimensions.paddingSizeDefault),
            ),
          ),
          Padding(
            padding:
            EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
            child: IconsButton(
              onPressed: () => Navigator.of(context).pop(true),
              text: confirmationButton!,
              // iconData: Icons.done,
              color: AppColor.primary,
              textStyle: const TextStyle(color: Colors.white),
              shape: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius:
                  BorderRadius.circular(Dimensions.radiusDefault)),
              padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeExtraSmall,
                  vertical: Dimensions.paddingSizeDefault),
              // iconColor: Colors.white,
            ),
          ),
        ],

        customView: Dialogs.holder,
        color: Colors.white,
      ),
    );
  }
}
