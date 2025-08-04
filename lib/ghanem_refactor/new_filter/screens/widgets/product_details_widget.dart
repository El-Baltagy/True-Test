import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

import '../../../../modules/puplic/widgets/ticker_widget.dart';

class ProductDetailsWidget extends StatelessWidget {

  final String title;
  final String subtitle;
  const ProductDetailsWidget({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 10,
            child: Text(
              "$title : ",
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.poppinsRegular.copyWith(color: Colors.black,fontSize: 15),
            ),
          ),
          const SizedBox(width: 10),
          /// todo: change widget because this widget is scroll horizontal by the text is long length keywords
          Expanded(
            flex: 10,
            child: TickerWidget(
              txt: subtitle ?? "",
              fontSize: Dimensions.fontSizeSemiSmall,
              textStyle: AppTextStyles.poppinsLight.copyWith(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w100)))]));

  }
}
