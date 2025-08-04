import 'package:flutter/material.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/add_button_widget.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';


class AddNewProductWidgetFavorite extends StatelessWidget {
  const AddNewProductWidgetFavorite({super.key,required this.title,required this.onTap,
    required this.colorBackground,required this.colorText});

  final String? title;
  final Color? colorBackground;
  final Color? colorText;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return AddButtonWidget (
      onTap: onTap,
      colorBackground: colorBackground,
      child: Center(
        child: Text(
          title!,
          style: AppTextStyles.poppinsRegular.copyWith(
            color: colorText,
            fontFamily: Fonts.poppins,
            fontWeight: FontWeight.w400,
            fontSize: Dimensions.fontSizeDefault,
          ),
        ),
      ),
    );
  }
}
