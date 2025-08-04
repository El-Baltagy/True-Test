

import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/remove_scroll_glow.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../app/services/validators.dart';
import '../../../app/utils/app_palette.dart';
import '../screens/widgets/input_text_form_field.dart';




class TxtControllerWithSingleSelectPopUpMenu extends StatefulWidget {

  final Color? titleColor;
  final bool   isSelected,enableTextInput;

  final String? hintText;
  final List<String> dropDownList;

  final VoidCallback? clearData;
    ValueNotifier<int?> notifierInt  ;
  final TextStyle? styleTextInPopMenu;
  final void Function()? actionIfUpdate;
  final FocusNode? focusNode, nextFocusNode;
      TxtControllerWithSingleSelectPopUpMenu({
    super.key,

    required this.notifierInt,
    this.styleTextInPopMenu,
    this.actionIfUpdate,

    this.isSelected=false,
    this.enableTextInput=true,

    required this.dropDownList,

    this.clearData,
    this.hintText,
    this.titleColor,
    this.focusNode, this.nextFocusNode,
  });

  @override
  State<TxtControllerWithSingleSelectPopUpMenu> createState() => _TxtControllerWithSingleSelectPopUpMenuState();
}

class _TxtControllerWithSingleSelectPopUpMenuState extends State<TxtControllerWithSingleSelectPopUpMenu> {

   late TextEditingController controller=TextEditingController(
     text:widget.notifierInt.value==null?null: widget.dropDownList[widget.notifierInt.value! ]
   );
    FocusNode focus=FocusNode();
   @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    focus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return ValueListenableBuilder(valueListenable:widget.notifierInt ,
      builder: (context, value, child) {
        GlobalKey<PopupMenuButtonState> popUpKey = GlobalKey();


      return buildInPutTextFormField(popUpKey, value, context);
    },);

  }

  Widget buildInPutTextFormField(GlobalKey<PopupMenuButtonState<dynamic>> popUpKey, int? value, BuildContext context) {


     return InputTextFormField(

      fillColor: AppColor.lightGrey,
       styleColor: AppColor.primary,
       onTap: (){
        if (!widget.enableTextInput) {
          return ;
        }
           popUpKey.currentState?.showButtonMenu();
           chooseSelectionBottomSheet(
               context,
               Padding(
                   padding: MediaQuery.of(context).viewInsets,
                   child: SizedBox(
                     height: 350.h,
                     child: Column(
                       children: [
                         SizedBox(
                           height: 25.h,
                         ),
                         Padding(
                           padding: EdgeInsets.symmetric(
                               horizontal: 10.w),
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Text(widget.hintText ?? LocaleKeys.typeUser.tr(),
                                 textAlign: TextAlign.end,
                                 style: TextStyle(
                                     fontSize: 15.sp,
                                     color: AppColor.black,
                                     fontWeight: FontWeight.w500
                                 ),),
                               InkWell(
                                 onTap: () => Navigator.pop(context),
                                 child: SizedBox(
                                   width: 25.w,
                                   height: 25.h,
                                   child: const Icon(Icons.close),
                                 ),
                               ),
                             ],
                           ),
                         ),
                         SizedBox(
                           height: 25.h,
                         ),
                         GlowRemoval(
                           child: Expanded(
                             child: ListView.separated(
                               shrinkWrap: true,
                               separatorBuilder: (context, index) =>
                                   Padding(
                                     padding:  EdgeInsets.symmetric(horizontal: 10.w),
                                     child: Container(height: 1.h,color: AppColor.lightSeparator,),
                                   ),
                               itemCount: widget.dropDownList.length ,
                               itemBuilder: (context, index) {


                                 return Padding(
                                   padding: EdgeInsets.symmetric(horizontal: 17.w,vertical: 3.h),
                                   child: InkWell(
                                     onTap: (){
                                       widget.notifierInt.value=null;
                                       widget.notifierInt.value=index;
                                       // controller.text=widget.dropDownList[index];
                                       if (widget.actionIfUpdate!=null) {
                                         widget.actionIfUpdate!();
                                       }
                                       controller.text= widget.dropDownList[index];
                                       Navigator.pop(context);
                                     },
                                     child: Row(
                                       mainAxisAlignment: MainAxisAlignment.start,
                                       children: [
                                         Expanded(
                                             child: Text(
                                               widget.dropDownList[index],
                                               style: TextStyle(
                                                   color: value ==index?
                                                   AppColor .primary :
                                                   AppColor .black, fontSize: 14.sp),
                                             )),
                                         SizedBox(width: 5.w,),

                                         Container(
                                           width: 25.w,
                                           height: 40.h,
                                           decoration: BoxDecoration(
                                               color:value ==index ? AppColor.primary : AppColor.white,
                                               // borderRadius: BorderRadius.circular(6.r),
                                               shape: BoxShape.circle,
                                               border: Border.all(
                                                 color: value ==index? AppColor.white : AppColor.darkGrey4 ,
                                                 width: 1.w,
                                               )
                                           ),
                                           child:value ==index? Center(
                                               child: Icon(Icons.done,size: 22.r,color: AppColor.white,)) :const SizedBox.shrink(),
                                         )


                                       ],
                                     ),
                                   ),

                                 );
                               },),
                           ),
                         ),
                         // CustomButton(
                         //   isText: true,
                         //   title: AppString.confirmInformation.translate(),
                         //   onTap: (){
                         //     print('...................${list.length}');
                         //     widget.onConfirm(list);
                         //     context.pop();
                         //   } ,
                         //
                         // )
                       ],
                     ),
                   )
               )
           );
       } ,

          textInputType: TextInputType.text,
          validator: (p0) =>ValidatorsImp.isEmptyField(context,p0),
          hintText:widget.hintText??LocaleKeys.typeUser.tr(),
          suffixIcon:!  widget.enableTextInput?
          SizedBox.shrink():
          SizedBox(
            height: 35.h,
            width: 35.w,
            child: const Icon(Icons.arrow_forward_ios),
          ),
          focusNode: focus,

          readOnly: widget.enableTextInput,
          nextFocusNode: widget.nextFocusNode,
          inputAction: TextInputAction.send,
          textEditingController: controller);
  }


    static void chooseSelectionBottomSheet(context,Widget widget){
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        enableDrag: true,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return ClipRRect(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.r),
                topRight: Radius.circular(25.r)),
            child: Container(
                color: AppColor.white,
                child: widget),
          );
        },
      );
    }

}

