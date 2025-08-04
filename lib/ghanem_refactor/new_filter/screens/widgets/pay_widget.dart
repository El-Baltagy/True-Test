import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';

import '../../../../app/utils/app_palette.dart';
import '../../../../modules/add_edit_filter/dynamic_widgets/payment/billing_manager.dart';
import '../../../business_logic/home_cubit/home_cubit.dart';
import '../../../business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';

class PayWidget extends StatefulWidget {
  const PayWidget({
    super.key,
    required this.packageId,
    required this.productID, this.callBackAction,

  });
  final int packageId;
  final String productID;
  final void Function(bool)? callBackAction;
  @override
  State<PayWidget> createState() => _PayWidgetState();
}

class _PayWidgetState extends State<PayWidget> {

bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    return SizedBox.shrink();
    return InkWell(
      onTap:() async{
        setState(() {
          isLoading=true;
        });
        await BillingManager.instance.pay(
          packageId: widget.packageId,
          productID:widget.productID ,
          callBackAction:(p0) {

            setState(() {
              isLoading=false;
            });
            if(p0){
              MyProductV2Cubit.get(context).getMyProductsIndex = 1;
              MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true );
              HomeCubit.get(context).getRecommendedData(page: 1) ;
              navigateAndFinish(widget: AppLayout());
            }
            if (widget.callBackAction!=null) {
              widget.callBackAction!(p0);
            }
            // print('result is.....\n\n\n\n\n\n\n\n\n$p0');
          } ,
        );

      },
      child: SizedBox(
        height: 30.h,
        width: 30.h,
        child:isLoading? const CircularProgressIndicator( ):
        Card(
          shadowColor: AppColor.white,
          elevation:  2.0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color:
          AppColor.white,
          child:
          const Icon(Icons.monetization_on_outlined,color: AppColor.primary,),
        ),
      ),
    );
  }
}
