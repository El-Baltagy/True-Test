import 'package:flutter/material.dart';
import 'package:shop/app/utils/app_palette.dart';

class ButtonDialog extends StatelessWidget {
  final bool normal;
  final String? txt;
  final Function()? onTap;

  const ButtonDialog({super.key, this.normal = true, this.txt, this.onTap});

  @override
  Widget build(BuildContext context) {
    Color? borderClr = normal ?  Colors.white : AppColor.colorAppGrey2 ;
    Color? clr = !normal ?  Colors.white : AppColor.colorAppSplash2 ;
    Color? txtClr = normal ?    Colors.white:Colors.black ;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(color: borderClr, borderRadius: BorderRadius.circular(5)),
        child: Container(
          height: 45,
          width:  MediaQuery.of(context).size.width * .30,
          decoration: BoxDecoration(color: clr, borderRadius: BorderRadius.circular(5)),
          child: Center(child: Text(txt ?? '', style: TextStyle(color: txtClr)))
        )
      )
    );
  }
}
