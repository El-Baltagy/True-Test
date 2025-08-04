import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/components.dart';

import '../../../../../../modules/app_layout/views/app_layout.dart';
import '../../../../../business_logic/home_cubit/home_cubit.dart';
import '../../../../../business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';

class SuccessAlertDialog extends StatelessWidget {
  final String title, buttonTxt1, imageUrl;
  final String? buttonTxt2;
  final double? height;
  final ValueNotifier<bool>?isLoadingPay;
  final Function()? onTapButton1,onTapButton2;

  const SuccessAlertDialog(
      {super.key,
      required this.title,
      required this.buttonTxt1,
        required this.imageUrl,
        this.buttonTxt2  ,
          this.isLoadingPay  ,
        this.height  ,
        this.onTapButton2  ,
      this.onTapButton1});

  static showSuccessDialougeOnAddAds(
    BuildContext context, {
    required String title,
        String? imageUrl,
    required String txtButton1,
     Function()? onTapButton1,
          String? txtButton2,
          double? height,
          ValueNotifier<bool>?isLoadingPay ,
        Function()? onTapButton2,

  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return PopScope(

            canPop: false,

            child: AlertDialog(
          content: SuccessAlertDialog(
            title: title,
            height: height,
            isLoadingPay:isLoadingPay ,
            imageUrl: imageUrl??"assets/images/svg/cash_payment-bro.svg",
            buttonTxt2: txtButton2,
            onTapButton2:onTapButton2 ,
            onTapButton1: onTapButton1,
            buttonTxt1: txtButton1,
          ),
          insetPadding: const EdgeInsets.all(0),
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(10.r),
            ),
          ),
          contentPadding: EdgeInsets.all(10.r),
        ));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return SizedBox(
      height: height ??size.height * 0.31,
      width: size.width * 0.8,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: InkWell(
              onTap:  () async{
                popIfUCan(context);
                await Future.delayed(const Duration(milliseconds: 1));
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                builder: (context) =>   AppLayout(index: buttonTxt2==null?0:1 ),
              ));
              } ,
              child: const Icon(Icons.close),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                margin: EdgeInsets.only(
                  top: 10.h,
                  bottom: 8.h,
                ),
                child: SvgPicture.asset(imageUrl,
                    height: 120.h, fit: BoxFit.scaleDown),
              ),
              Padding(
                padding: EdgeInsets.all(6.h),
                child: Tooltip(
                  message: title,
                  decoration: BoxDecoration(
                      color: AppColor.primary.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(10.r)),
                  margin: EdgeInsets.all(18.r),
                  preferBelow: false,
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppColor.black,
                    ),
                    // maxFontSize: 15.sp,
                    // minFontSize: 13.sp,
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const Spacer(),
              buttonTxt2!=null?
              SizedBox(
                height: 38.h,
                child: Row(
                  children: [
                    Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap:  onTapButton2??  () async {
                            popIfUCan(context);
                            await Future.delayed(const Duration(milliseconds: 1));
                            Navigator.of(context).pushReplacement(MaterialPageRoute(
                              builder: (context) => const AppLayout(index: 1),
                            ));
                            MyProductV2Cubit.get(context).getMyProductsIndex = 1;
                            MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true );
                            HomeCubit.get(context).getRecommendedData(page: 1) ;
                          },
                          child: Card(
                            elevation: 3,
                            child: Container(
                              alignment: AlignmentDirectional.center,
                              decoration: BoxDecoration(
                                  color: AppColor.white,
                                  border: Border.all(
                                      color: AppColor.black,
                                      width: 1
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(5.sp))
                              ),
                              child:Text(buttonTxt2??'',
                                style:TextStyle(
                                    fontSize: 18.sp
                                ),
                              ) ,

                            ),
                          ),
                        )

                    ),
                    10.horizontalSpace,
                    Expanded(
                        flex: 1,
                        child: StatefulBuilder(
                          builder: (context, setState) {
                            Widget payButton=InkWell(
                              onTap:   onTapButton1,
                              child: Container(
                                alignment: AlignmentDirectional.center,

                                decoration: BoxDecoration(
                                    color: AppColor.primary,
                                    borderRadius: BorderRadius.all(Radius.circular(5.sp))
                                ),
                                child:Text(buttonTxt1,
                                  style:TextStyle(
                                    fontSize: 18.sp,
                                    color: AppColor.white,
                                  ),
                                ) ,

                              ),
                            );
                            return payButton;
                            if(isLoadingPay==null){
                              return payButton;
                            }
                            return ValueListenableBuilder(valueListenable:isLoadingPay! ,
                                builder: (context, value, child) => value?
                                Container(
                                    margin: EdgeInsets.symmetric(horizontal: 50.w),
                                    child: CircularProgressIndicator()):
                                payButton);
                          },
                        )

                    ),
                    ],
                ),
              ):
              ElevatedButton(
                onPressed: onTapButton1,
                 child: Text(buttonTxt1),
              ),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}
