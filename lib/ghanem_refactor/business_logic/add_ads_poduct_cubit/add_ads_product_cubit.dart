import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/data/webservices/api_services/add_ads_product_service.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';

import '../../../app/utils/components.dart';
import '../../../data/models/banner_response_model.dart';
import '../../../modules/add_edit_filter/dynamic_widgets/payment/billing_manager.dart';
import '../../../modules/add_edit_filter/dynamic_widgets/payment/coin_package_repo.dart';
import '../../../modules/app_layout/views/app_layout.dart';
import '../../../translations/locale_keys.g.dart';
import '../../new_filter/screens/widgets/common_widgets/dialogs/success_dialog.dart';
 part 'add_ads_product_state.dart';


class AddAdsProductCubit extends Cubit<AddAdsProductState> {
  AddAdsProductCubit() : super(AddAdsProductInitial());

  static AddAdsProductCubit get(BuildContext context) => BlocProvider.of(context);
  change(){
   emit( AddAdsProductInitial());
  }




   addAdsProductUser(BuildContext context, String link, File image) async {

    emit(AddAdsProductLoading());
     var res = await AddAdsProductService.addAdsProductUser(context, link, image);
     res.fold(
           (l) => emit(AddAdsProductFailure(l.message)),


           (r) async {

         await  BillingManager.instance.getAllPackages()  ;

         emit(AddAdsProductSuccessfully(BillingManager.instance.products.isNotEmpty,r));


       },
     );




   }
 }
