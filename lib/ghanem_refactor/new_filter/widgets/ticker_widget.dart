
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ticker_text/ticker_text.dart';

import '../../../app/utils/app_palette.dart';

class TickerWidget extends StatelessWidget {
  const TickerWidget({
    super.key, this.fontSize, required this.txt, this.textStyle,
  });
  final double? fontSize ;
  final TextStyle? textStyle ;
  final String txt;
  @override
  Widget build(BuildContext context) {
    // re SizedBox
    return TickerText(
        scrollDirection: Axis.horizontal,
        speed: 15,
        startPauseDuration: const Duration(seconds: 2),
        endPauseDuration: const Duration(seconds: 2),
        returnDuration: const Duration(milliseconds: 800),
        primaryCurve: Curves.fastOutSlowIn,
        returnCurve: Curves.slowMiddle,
        child:   Text(txt,
          textAlign: TextAlign.center,
          style:textStyle?? TextStyle(fontSize:fontSize?? 13.5.sp,
              color: AppColor.primary,
              overflow: TextOverflow.ellipsis
          ),
        )
    );
  }
}