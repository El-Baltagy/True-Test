import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../app/utils/app_palette.dart';
import '../../../modules/add_edit_filter/dynamic_widgets/form_builder/form_builder.dart';

class DropDownCurrency extends StatefulWidget {
  final Function(CurrencyInfo? info ) onChange;
  final CurrencyInfo? initValue;
  final bool  isHaveStar;
  final String? Function(String?)? validator;
  static  GlobalKey<FormState> formKey  = GlobalKey<FormState>();

  const DropDownCurrency({super.key,
    required this.onChange,
    required this.isHaveStar,
    required this.validator,
    this.initValue});

  @override
  State<DropDownCurrency> createState() => _DropDownCurrencyState();
}

class _DropDownCurrencyState extends State<DropDownCurrency> {
  late CurrencyInfo? selectedValue = widget.initValue; // Variable to store the selected value
    List<CurrencyInfo> options = CurrencyChangeScreen.locals;

  @override
  Widget build(BuildContext context) {

    return  Form(
      key: DropDownCurrency.formKey ,
      child: Column(
        children: [
          Row(
            children: [
              Text( LocaleKeys.currency.tr(),
                style: TextStyle(
                    fontSize: 12.sp
                ),
              ),
              if(widget.isHaveStar)
                Text(" *",
                  style: TextStyle(
                      color: AppColor.colorAppRedPrimary,
                      fontSize: 12.sp
                  ),
                ),

            ],
          ),
          SizedBox(height: 4,),
          FormField(
            validator:widget.validator ,
            builder: (field) {
              bool isAr = Localizations.localeOf(context).languageCode == "ar";
              Widget x=Row(
                children:List.generate(options .length, (index) =>   Expanded(
                  child: Container(
                    margin: isAr?EdgeInsets.fromLTRB(

                        index==options.length-1?0:index==0?14.w:7.w, 0,
                        index==options.length-1?14:index==0?0:7.w, 0):
                    EdgeInsets.fromLTRB(
                        index==options.length-1?14:index==0?0.w:7.w,
                        0,
                        index==options.length-1?0:index==0?14:7.w,
                        0)
                    ,
                    child: InkWell(
                      onTap: () {
                        selectedValue = options[index];
                        widget.onChange(selectedValue);
                        DropDownCurrency.formKey.currentState?.validate();
                        setState(() {});
                      },
                      child: Container(
                        height: 44.h,
                        decoration: BoxDecoration(
                          border: Border.all(

                            color: selectedValue?.id==options[index].id  ? Colors.transparent : Colors.grey,
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                          color: selectedValue==options[index]  ? AppColor.primary : AppColor.white,
                        ),

                        child: Center(
                          child: Text(
                            options[index].symbol??"",
                            style: TextStyle(
                              fontSize: 14,
                              /// todo: change color when data is null color is grey and when not null color is black
                              color: selectedValue?.id==options[index] .id ? AppColor.white : AppColor.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),),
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
                          borderRadius: BorderRadius.circular( 8.r)
                      ),
                      // padding: EdgeInsets.all(  8.r),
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

        ],
      ),
    );
    // return DropdownButton<CurrencyInfo>(
    //   padding: EdgeInsets.zero,
    //   hint: Text(LocaleKeys.currency.tr(),maxLines: 2,overflow: TextOverflow.ellipsis,),
    //   value: selectedValue,
    //   // icon: Icon(Icons.watch_later_outlined,size: 1,),
    //   icon: const Icon(Icons.keyboard_arrow_down),
    //   onChanged: (CurrencyInfo? newValue) {
    //     selectedValue = newValue;
    //     widget.onChange(selectedValue);
    //     setState(() {});
    //   },
    //   items: options.map<DropdownMenuItem<CurrencyInfo>>((CurrencyInfo value) {
    //     return DropdownMenuItem<CurrencyInfo>(
    //       value: value,
    //       child: Center(child: Text(value.symbol)),
    //     );
    //   }).toList(),
    // );
  }
}
