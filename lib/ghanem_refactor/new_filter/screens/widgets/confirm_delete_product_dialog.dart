import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/translations/locale_keys.g.dart';

import 'alert_dialog_warining_delete_product.dart';

enum DeleteReason {
  soldInPazar,
  soldOutPazar,
  deleted,
}

class ConfirmDeleteProductDialog extends StatefulWidget {
  final String productName;

  const ConfirmDeleteProductDialog({super.key, required this.productName});

  @override
  State<ConfirmDeleteProductDialog> createState() => _ConfirmDeleteProductDialogState();
}

class _ConfirmDeleteProductDialogState extends State<ConfirmDeleteProductDialog> {
  DeleteReason? selectedReason;

  @override
  Widget build(BuildContext context) {
    return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
        alignment: Alignment.bottomCenter,
        insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
        child: CustomDialogWidget(
          msgStyle: const TextStyle(height: 2),
          msg: widget.productName,
          customView: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Text(
                  LocaleKeys.whyUWantDeleteProduct.tr(),
                  style: const TextStyle(color: Colors.blueGrey, overflow: TextOverflow.ellipsis),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ...DeleteReason.values.map((e) => oneOption(e)),
              ],
            ),
          ),
          actions: actions(context),
        ));
  }

  InkWell oneOption(DeleteReason e) {
    return InkWell(
      onTap: () => setState(() => selectedReason = e),
      child: SizedBox(
        height: 35,
        child: Row(
          children: [
            Container(
              // height: 20,
              width: 20,
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey, width: .5)),
              child: selectedReason != e ? null : const Center(child: CircleAvatar(backgroundColor: AppColor.primary, radius: 6)),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(e.getTitle(), maxLines: 2, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }

  List<Widget> actions(BuildContext context) {
    return [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
        child: IconsButton(
          onPressed: () => Navigator.of(context).pop(null),
          text: LocaleKeys.cancel.tr(),
          shape:
              OutlineInputBorder(borderSide: const BorderSide(color: AppColor.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
          textStyle: const TextStyle(color: Colors.black),
          padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
        child: IconsButton(
          onPressed: () {
            if (selectedReason == null) {
              showDialog(context: context, builder: (_) => const AlertDialogWariningDeleteProduct());
              return;
            }
            Navigator.of(context).pop(selectedReason);
          },
          text: LocaleKeys.delete.tr(),
          // iconData: Icons.done,
          color: AppColor.primary,
          textStyle: const TextStyle(color: Colors.white),
          shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
          padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
          // iconColor: Colors.white,
        ),
      ),
    ];
  }
}

extension DeleteReasonEx on DeleteReason? {
  String getKey() {
    return switch (this) {
      null => "",
      DeleteReason.soldOutPazar => "soldOutPazar",
      DeleteReason.soldInPazar => "soldInPazar",
      DeleteReason.deleted => "deleted",
    };
  }

  String getTitle() {
    return switch (this) {
      null => "",
      DeleteReason.soldOutPazar => LocaleKeys.productDeleteReason2SoldOut.tr(),
      DeleteReason.soldInPazar => LocaleKeys.productDeleteReason1SoldIn.tr(),
      DeleteReason.deleted => LocaleKeys.productDeleteReason3Deleted.tr(),
    };
  }
}
