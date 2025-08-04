import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../app/utils/strings.dart';
import '../../../puplic/widgets/custom_button.dart';
import '../../data/models/all_package_payment_model.dart';
import '../../data/models/coin_package_response.dart';

class PackageWidget extends StatefulWidget {
  AllPackageResponseModel? allPackageResponsePayment;
  void Function()? onTapBuyPackage;

  PackageWidget({super.key, required this.allPackageResponsePayment,required this.onTapBuyPackage});

  @override
  State<PackageWidget> createState() => _PackageWidgetState();
}

class _PackageWidgetState extends State<PackageWidget> {
  String? timeNow;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // timeNow = DateHelper.dateTimeNow();
  }

  @override
  Widget build(BuildContext context) {
    // AccountCubit accountCubit =AccountCubit.get(context,listen: true);
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
      child: Card(
        color: AppColor.white,
        shadowColor: AppColor.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.0)),
        elevation: 2.0,
        child: Container(
          width: width,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.0)),
          child: Column(
            children: [
              Container(
                height: 45.h,
                width: width,
                decoration:   BoxDecoration(
                    color: AppColor.packageColor,
                    borderRadius:   const BorderRadius.only(
                        topLeft: Radius.circular(6.0),
                        topRight: Radius.circular(6.0))),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${widget.allPackageResponsePayment?.name}',
                        style:
                            TextStyle(color: AppColor.black, fontSize: 14.sp),
                      ),
                      pricePackageWidget(
                          pricePackage: widget.allPackageResponsePayment?.price
                                  .toString() ?? "")
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  children: [
                    5.verticalSpace,
                    itemPackageWidget(
                        widget.allPackageResponsePayment?.name ?? ""),
                    5.verticalSpace,
                    itemPackageWidget(
                        widget.allPackageResponsePayment?.name ?? ""),
                    5.verticalSpace,
                    itemPackageWidget(widget.allPackageResponsePayment?.name ?? ""),
                  ],
                ),
              ),
              10.verticalSpace,
              widget.allPackageResponsePayment?.subscribe == 1 ?
              AppStrings.isHavePackage == false ?
              registerPackageButton (txt: LocaleKeys.registerPackage.tr(),onPressed: widget.onTapBuyPackage) :
              registerPackageButton (txt: LocaleKeys.renewPackage.tr(),onPressed: widget.onTapBuyPackage) :
              registerPackageButton (txt: LocaleKeys.registerPackage.tr(),onPressed: widget.onTapBuyPackage),
              // accountCubit.profileUserModel!.data!.package!.expiration!
              //     .compareTo(DateHelper.dateTimeNow()) <= 0 ?
              // reNewPackage (
              //   accountCubit,
              // ) : reNewPackage (accountCubit) : buyPackage (accountCubit),
              10.verticalSpace
            ],
          ),
        ),
      ),
    );
  }

  Widget registerPackageButton({required String txt,required void Function()? onPressed}) => CustomButton(
        buttonText: txt,
        height: 40.h,
        fontSize: 15.sp,
        onPressed: onPressed,
        width: 135.w,
        bgColor: AppColor.primary,
      );

  Widget pricePackageWidget({required String pricePackage}) => Row(
        children: [
          Text(
            '$pricePackage EUR',
            // '$pricePackage ${LocaleKeys.currencyPrice.tr()}',
            style: TextStyle(
                color: AppColor.black,
                // decoration: TextDecoration.lineThrough,
                fontSize: 11.sp),
          ),
        ],
      );

  Widget itemPackageWidget(String title) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.w,),
        child: Row(
          children: [
            Container(
              height: 8.h,
              width: 8.w,
              decoration: const BoxDecoration(
                  color: AppColor.primary, shape: BoxShape.circle),
            ),
            SizedBox(
              width: 5.w,
            ),
            Expanded(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(color: AppColor.black, fontSize: 13.sp),
              ),
            )
          ],
        ),
      );

  Widget specialItemPackageWidget(String title) => Row(
        children: [
          Container(
            height: 8.h,
            width: 8.w,
            decoration: const BoxDecoration(
                color: AppColor.primary, shape: BoxShape.circle),
          ),
          SizedBox(
            width: 2.w,
          ),
          Expanded(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              maxLines: 4,
              style: TextStyle(color: AppColor.black, fontSize: 12.sp),
            ),
          )
        ],
      );
}
