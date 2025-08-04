import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/form_builder/form_builder.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/modules/add_edit_filter/views/add_screen/add_product_view_model.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../dynamic_widgets/payment/billing_manager.dart';

class AddCategoryScreen extends StatefulWidget {
  final Categoree category;


  const AddCategoryScreen({super.key, required this.category  });

  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final AddCategoryViewModel _model = AddCategoryViewModel(widget.category, _refresh );

  @override
  void initState() {
    _model.init();
    print(widget.category.id);
    super.initState();
  }
  @override
  void dispose() {
    // TODO: implement dispose
  _model.disopose();
  // _model.disopose();
    super.dispose();
  }
    final ValueNotifier<int>_notifierInt=  ValueNotifier<int>( 0);
  // late final ValueNotifier<int>_notifierInt=  ValueNotifier<int>(widget.isFilterPage?1:0);

 backScreen(bool isLoading){
   if (isLoading) {
     return ;
   }
   if (_notifierInt.value==0) {
     Navigator.pop(context);
   }  else{
     _notifierInt.value=0;
   }
 }
  @override
  Widget build(BuildContext context) {
    // return SizedBox();
    return ValueListenableBuilder(valueListenable: FormBuilder.notifierLoading, builder: (context, isLoading, child) {
      return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if(didPop)return ;
          backScreen(isLoading);
        },
        child: Scaffold(

          body: _model.isBodyLoading
              ? const Center(child: CircularProgressIndicator())
              : AppBodyTemplateWidget(
              title: LocaleKeys.newProduct.tr(),
              onBack:() => backScreen(isLoading) ,
              child: FormBuilder(
                  isAdd: true,
                  notifierInt: _notifierInt,
                  controllers: _model.getAllControllers,
                  onConfirm:_model.onConfirmForm,
                  valueNotifier: _model.notifierTop,
                  title:LocaleKeys.add.tr()
              )),
        ),
      );
    },);
  }
}
