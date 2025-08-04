import 'package:awesome_select/awesome_select.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/ticker_widget.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/price_type.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/drop_down_currency.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../../ghanem_refactor/new_filter/widgets/text_field.dart';
import '../../../app_layout/views/app_layout.dart';
import '../form_builder/form_builder.dart';
import '../normal_text_field/details_handler.dart';

class TypePriceWidget extends StatefulWidget {
  final DynamicPriceInfoController controller;
  static  GlobalKey<FormState> formKey  = GlobalKey<FormState>();

  const TypePriceWidget({super.key, required this.controller});

  @override
  State<TypePriceWidget> createState() => _TypePriceWidgetState();
}

class _TypePriceWidgetState extends State<TypePriceWidget> {




  @override
  Widget build(BuildContext context) {
    // return SizedBox();
    return Form(
      key:TypePriceWidget.formKey ,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text( LocaleKeys.priceType.tr(),
                style: TextStyle(
                    fontSize: 12.sp
                ),
              ),
              if(widget.controller.isHaveStarPriceType())
                Text(" *",
                  style: TextStyle(
                      color: AppColor.colorAppRedPrimary,
                      fontSize: 12.sp
                  ),
                ),

            ],
          ),
          SizedBox(height: 4.h),

          FormField(
            validator:widget.controller.validateTextFieldPriceType ,
            builder: (field) {
              bool isAr = Localizations.localeOf(context).languageCode == "ar";
              Widget x=Row(
                children:List.generate(_getData().length, (index) =>   Expanded(
                  child: Container(
                    margin:isAr? EdgeInsets.fromLTRB(

                         index==_getData().length-1?0:index==0?14:7.w, 0,
                        index==_getData().length-1?14:index==0?0.w:7.w , 0) :
                    EdgeInsets.fromLTRB(
                        index==_getData().length-1?14:index==0?0:7.w, 0,
                        index==_getData().length-1?0:index==0?14:7.w , 0)

                    ,
                    child: InkWell(
                      onTap: () {
                        widget.controller.onChangePriceTypeLocal(_getData()[index].value);
                        TypePriceWidget.formKey.currentState?.validate();
                      },
                      child: Container(
                        height: 44.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: widget.controller.currentData?.priceTypeModel?.title==_getData()[index].title ?
                            Colors.transparent : Colors.grey,
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                          color: widget.controller.currentData?.priceTypeModel?.title==_getData()[index].title ? AppColor.primary : AppColor.white,
                        ),
                          child: Center(
                            child: TickerWidget(
                                txt:  _getData()[index].title??"",
                                fontSize: Dimensions.fontSizeSemiSmall,
                                textStyle: AppTextStyles.poppinsLight.copyWith(
                                  fontSize: 14,
                                  /// todo: change color when data is null color is grey and when not null color is black
                                  color: widget.controller.currentData?.priceTypeModel?.title==_getData()[index].title ? AppColor.white : AppColor.black,
                                )
                            ),
                          )
                      )
                    )
                  )
                ),
                )
              );
            if (field.hasError) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1,
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(8.r)
                    ),
                    // padding: EdgeInsets.symmetric(vertical:   5),
                    // height: 1,

                    child: x,
                  ),
                  SizedBox(height: 4.h,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text( field.errorText??"",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w300,
                      fontSize: 13.sp
                    ),
                    ),
                  )
                ],
              );
            }
            return x;
          },),

          if (widget.controller.showCurrency)
            ...[
              SizedBox(height: 12.h),
              DropDownCurrency(
                validator: widget.controller.validateTextFieldPriceCode,
                isHaveStar: widget.controller.isHaveStarPriceCode(),
                onChange: widget.controller.onChangeCurrencyCodeLocal,
                initValue: widget.controller.currentData?.currencyCode,
              )
            ],


      //     DefaultInPutTextFormField(
      //         readOnly:true ,
      //
      //        validator: widget.controller.validateTextFieldPriceType,
      //        prefixIcon: SmartSelect<PriceTypeModel?>.single(
      //            title: LocaleKeys.priceType.tr(),
      //            modalFilter: true,
      //            modalFilterAuto: true,
      //            placeholder: '',
      //            selectedChoice: _selectedChoice,
      //            onModalClose: (_, __) => {FocusScope.of(context).requestFocus(FocusNode())},
      //            tileBuilder: (context, value) => InkWell(onTap: value.showModal,
      //                child: tileBuilder()),
      //            modalType: S2ModalType.bottomSheet,
      //            choiceItems: _getData(),
      //            selectedValue: widget.controller.currentData?.priceTypeModel,
      //            onChange: (state) async {
      //              widget.controller.onChangePriceTypeLocal(state.value);
      //            }),
      //
      //      ),
      //
      //
      //     SizedBox(height: 4.h),
      // if (widget.controller.showCurrency)
      // DefaultInPutTextFormField(
      // readOnly:true ,
      // validator: widget.controller.validateTextFieldPriceCode,
      // prefixIcon: buildDropDownCurrencyCode(),
      // ),

        ],
      ),
    );



  }

  Container buildDropDownCurrencyCode() {
    return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        margin: const EdgeInsets.symmetric(horizontal: 1, vertical: 1),
        decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(5)),
        child: DropDownCurrency(
          onChange: widget.controller.onChangeCurrencyCodeLocal,
          initValue: widget.controller.currentData?.currencyCode, isHaveStar: true,
          validator: (x  ) {
            return  null ;
        },
        ));
  }

  List<S2Choice<PriceTypeModel>> _getData() {
    // List<T> data = await _controller.getData(_controller.currentParentId);
    List<PriceTypeModel> data = PriceTypeModel.getAll();
    List<S2Choice<PriceTypeModel>> newData = [];
    for (var value in data) {
      newData.add(
        S2Choice<PriceTypeModel>(
          value: value,
          title: value.title,
        ),
      );
    }
    return newData;
  }




  Widget tileBuilder() => Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
          Text(  widget.controller.currentData?.priceTypeModel?.title ?? ""
                 ,
            style: TextStyle(
              fontSize: 14,
              /// todo: change color when data is null color is grey and when not null color is black
              color: widget.controller.currentData?.priceTypeModel == null ? AppColor.grey : AppColor.black,
            ),
          ),

              Image.asset("assets/images/Icon ionic-ios-arrow-dropdown.png",
                width:18 ,
                height:18 ,
              )
        ]),
      );

  // ===============================

  @override
  void initState() {
    widget.controller.init();
    widget.controller.onChangePriceTypeLocal(widget.controller.currentData?.priceTypeModel);
    // widget.controller.addListener(() {
    //   if (mounted) setState(() {});
    // });
    super.initState();
  }
}
