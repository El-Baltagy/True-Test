import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';

class DeleteAndEditButtonMyProduct extends StatelessWidget {
  // final ProductModel product  ;
  final Function()?   onDelete ;
  final Function()?   onEdit ;
  const DeleteAndEditButtonMyProduct({super.key,  this.onDelete,  this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        3.heightBox,
        deleteAndEditNew(context),
      ],
    );
  }

  // delete and edit buttons
  Widget deleteAndEditNew(context) => Row(
    children: [
      oneButton(LocaleKeys.edit.tr(), false, onTap: onEdit??()=>{}),
      const SizedBox(width: 10),
      oneButton(LocaleKeys.delete.tr(), true, onTap: onDelete??()=>{}),
    ],
  );

  // one button (delete or edit)
  Widget oneButton(String txt, bool white, {required Function() onTap}) => Expanded(
    child: InkWell(
      onTap: onTap,
      child: Container(
        height: 31.h,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: white ? Colors.white : AppColor.primary,
          boxShadow: const [
            BoxShadow(color: Colors.grey, spreadRadius: .1, blurRadius: .1)
          ],
          borderRadius: const BorderRadius.all(Radius.circular(5)),
        ),
        child: Center(
            child: Text(txt,
                style: TextStyle(
                  fontSize: 18,
                  color: !white ? Colors.white : AppColor.primary,
                ))),
      ),
    ),
  );

}
