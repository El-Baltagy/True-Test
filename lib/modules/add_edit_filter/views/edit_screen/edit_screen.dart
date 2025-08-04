import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/form_builder/form_builder.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/modules/add_edit_filter/views/edit_screen/edit_screen_view_model.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../app/utils/app_palette.dart';
import '../../../../ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import '../../../../ghanem_refactor/new_filter/screens/widgets/pay_widget.dart';

class EditScreen extends StatefulWidget {
  // final NewProductDetailsModel product;
  final int? productId, categoryID;

  const EditScreen({
    super.key,
    required this.productId,
    required this.categoryID,
  });

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final EditScreenViewModel _model = EditScreenViewModel(widget.productId ?? 5274, widget.categoryID ?? 1, _refresh);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _model.dispose;
    _notifierInt.dispose;
    super.dispose();
  }
  final ValueNotifier<int>_notifierInt=  ValueNotifier<int>( 0);

  back(bool isLoading){
    if (isLoading) {
      return ;
    }
    if (_notifierInt.value==1) {
      _notifierInt.value=0;

    }  else if (_model.isLoadingDelete){
      ToastManager.warning("please wait to delete product");
    }else{
      Navigator.pop(context);
    }


  }
  @override
  Widget build(BuildContext context) {
    // print("currentState from build edit screen : ${_model.currentState}");

    Widget body = switch (_model.currentState) {
      EditState.loading => loadingWidget(),
      EditState.done => bodyDone(),
      EditState.error => dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: 'product_not_found'),
    };

    return ValueListenableBuilder(valueListenable: FormBuilder.notifierLoading, builder: (context, isLoading, child) {
      return PopScope(
        canPop: false,
        onPopInvoked:   (did) async {
          if(did )return ;
          back(isLoading);

        },
        child: Scaffold(
          body: body,
        ),
      );
    },);
  }

  Widget bodyDone() {
    return ValueListenableBuilder(valueListenable:FormBuilder.notifierLoading , builder: (context, value, child) {
      return AppBodyTemplateWidget(
          onBack:() =>   back(value),

        icon: Row(
        children: [
          deleteIcon(),
          // if (_model.editData.oldData.is_active == 0) ...[
          //   15.horizontalSpace,
          //   PayWidget(
          //     packageId: _model.editData.oldData.package_id!,
          //     productID: widget.productId.toString(),
          //   ),
          // ]
        ],
      ),
          title: LocaleKeys.edit.tr(),
          child: FormBuilder(
              notifierInt:_notifierInt ,
              valueNotifier: _model.topNotifier,
              controllers: _model.getAllControllers,
              onConfirm: _model.onConfirmForm, title: LocaleKeys.save.tr()));
    },);
  }

  Widget deleteIcon() {
    if (_model.isLoadingDelete) return loadingWidget(const Color(0xffEE7F7F));
    return InkWell(
      onTap: () => _model.deleteProduct(context),
      child:SizedBox(
        height: 30.h,
        width: 30.h,
        child:
        Card(
          shadowColor: AppColor.white,
          elevation:  2.0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color:
          AppColor.white,
          child:
          const Icon(Icons.delete_rounded, color: Color(0xffEE7F7F)),
        ),
      ),

    );
  }
}
