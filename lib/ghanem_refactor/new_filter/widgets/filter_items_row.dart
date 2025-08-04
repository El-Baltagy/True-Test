// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:shop/app/extensions/context.dart';
// import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
// import 'package:shop/modules/add_edit_filter/fliters_builder_data/base_filter_data.dart';
// import 'package:shop/translations/locale_keys.g.dart';
// import 'package:shop/app/utils/app_palette.dart';
//
// class FilterItemsRow extends StatefulWidget {
//   final BaseFilterData filterDataController;
//   final Function(BaseFilterData controller)? onDeleteItem;
//   final Function()? onTapItem;
//
//   const FilterItemsRow({super.key, required this.filterDataController, this.onDeleteItem, this.onTapItem});
//
//   @override
//   State<FilterItemsRow> createState() => _FilterItemsRowState();
// }
//
// class _FilterItemsRowState extends State<FilterItemsRow> {
//   List<String?> get filterItems => widget.filterDataController.toList.map((e) => e.txtToFilter).toList();
//
//   @override
//   Widget build(BuildContext context) {
//     return filterItemsSelected();
//   }
//
//   Widget filterItemsSelected() => SizedBox(
//         height: 40,
//         child: ListView.builder(
//           itemCount: filterItems.length,
//           scrollDirection: Axis.horizontal,
//           itemBuilder: (_, i) => filterItem(filterItems[i], i),
//         ),
//       );
//
//   Widget filterItem(String? name, int index) {
//     if (name == null) return const SizedBox.shrink();
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       child: Container(
//         decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: AppColor.lightPrimary),
//         child: Row(
//           children: [
//             // name of one filter item
//             InkWell(
//               onTap: onTapXItem,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 10),
//                 child: Text(name),
//               ),
//             ),
//             // icon delete item from filter and recall filter screen with new filterController
//             InkWell(
//               onTap: () => onTapX(index),
//               // onTap: () {print(context.locale);},
//               child: Container(
//                   height: double.infinity, width: 33, decoration: BoxDecoration(color: AppColor.primary, borderRadius: borderRadius()), child: const Icon(Icons.close, color: Colors.white)),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   BorderRadius borderRadius() {
//     double size = 5;
//      // return BorderRadius.all(Radius.circular(size));
//     if (!context.isRTL) return BorderRadius.only(bottomRight: Radius.circular(size), topRight: Radius.circular(size));
//     return BorderRadius.only(bottomLeft: Radius.circular(size), topLeft: Radius.circular(size));
//   }
//
//   void onTapX(int index) {
//     var f = widget.filterDataController;
//     int countCurrentItems = filterItems.where((e) => e!= null).length;
//     int minFilterItemToCallApi = 1;
//     if (countCurrentItems <= minFilterItemToCallApi) {
//       ToastManager.warning(LocaleKeys.youMustSelectOneItem.tr());
//       return;
//     }
//     f.toList[index].setCurrentDataAndUpdate(null);
//     if (widget.onDeleteItem != null) widget.onDeleteItem!(f);
//     setState(() {});
//   }
//
//   void onTapXItem() {
//     if (widget.onTapItem != null) widget.onTapItem!();
//   }
// }
