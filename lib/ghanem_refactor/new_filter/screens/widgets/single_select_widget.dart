import 'package:flutter/material.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/row_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

class SingleSelectWidget extends StatefulWidget {
  final Future<List<Categoree>> Function() getCategory;
  final Function(Categoree category) onTapOneItem;

  const SingleSelectWidget({super.key, required this.getCategory, required this.onTapOneItem});

  @override
  State<SingleSelectWidget> createState() => _SingleSelectWidgetState();
}

class _SingleSelectWidgetState extends State<SingleSelectWidget> {
  List<Categoree>? _list;

  @override
  void initState() {

    init();
    super.initState();
  }

  bool _isLoadin = true;

  void init() async {
    _list = await widget.getCategory();
    _isLoadin = false;
    setState(() {});
   }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: Dimensions.paddingSizeDefault,
        right: Dimensions.paddingSmall,
        left: Dimensions.paddingSmall,
      ),
      decoration: const BoxDecoration(color: AppColor.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25))),
      child: _isLoadin ? const Center(
          child: CircularProgressIndicator(color: AppColor.primary)) :
      ListView.separated(
          itemBuilder: (c, i) => RowButton(
            imgUrl: _list?[i].image ?? "http://shop-crm.germaniatek.net/public/storage/uploads/categories/lcpREMxy6zczQH7st9M5xNruJSNdc48QgsRsK9YI.png",
            title: _list?[i].getName() ?? "title",
            onTap: () => widget.onTapOneItem(_list![i]),
          ),
          separatorBuilder: (_, __) => const SizedBox(height: 0),
          itemCount: _list?.length ?? 0),
    );
  }






}
