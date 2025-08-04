// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
// import 'package:shop/app/utils/app_palette.dart';
// import 'package:shop/app/utils/dimensions.dart';
//
// class CategoryListItemWidget extends StatelessWidget {
//   const CategoryListItemWidget({
//     Key? key,
//     required this.categoryListItemModel,
//     required this.onTap,
//   }) : super(key: key);
//   final Categoree categoryListItemModel;
//   final Function() onTap;
//
//   @override
//   Widget build(BuildContext context) {
//     // print(widget.categoryListItemModel.name ?? '');
//     return InkWell(
//       onTap: onTap,
//       child: Column(
//         // mainAxisAlignment: MainAxisAlignment.spaceAround,
//
//         children: [
//           Container(
//               // height: 56.h,
//               // width: 56.w,
//             alignment: Alignment.bottomCenter,
//               padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
//               decoration: const BoxDecoration(
//                 borderRadius: BorderRadius.all(Radius.circular(10)),
//                 shape: BoxShape.rectangle,
//                 color: AppPalette.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppPalette.shadowColor,
//                     spreadRadius: 0.7,
//                     blurRadius: 3,
//                     offset: Offset(0, 2), // changes position of shadow
//                   ),
//                 ],
//               ),
//               child: CachedNetworkImage(
//                 imageUrl: categoryListItemModel.image!,
//                 height: 25.sp,
//                 width: 25.sp,
//                 fit: BoxFit.contain,
//               )),
//           const SizedBox(height:8 ),
//           SizedBox(
//               width: Dimensions.paddingSizeSmall + 25.sp + 8,
//               height: 25,
//               child: Text(
//                 textAlign: TextAlign.center,
//                 categoryListItemModel.name ?? '',
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(fontSize: 10,fontWeight: FontWeight.w600,color: Colors.black54),
//               )),
//         ],
//       ),
//     );
//   }
// }
