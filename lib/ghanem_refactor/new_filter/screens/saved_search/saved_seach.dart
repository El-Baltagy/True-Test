import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/saved_search/save_history.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/saved_search/save_search_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../widgets/uti.dart';

class SavedSearch extends StatefulWidget {
  const SavedSearch({super.key});

  @override
  State<SavedSearch> createState() => _SavedSearchState();
}

class _SavedSearchState extends State<SavedSearch> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final SaveSearchViewModel _model = SaveSearchViewModel(_refresh);

  final BorderRadius _radios = BorderRadius.circular(5);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(_model.title),
        leading: InkWell(onTap: () => Navigator.of(context).pop(), child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
      ),
      body: _model.isBodyBusy ? loadingWidget() : body(),
    );
  }

  Widget body() {
    if(_model.listSaved.isEmpty) return  Center(child: dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "no_search_res",height: 200,width: 200));
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (_model.isBodyUpdate) updateLine(),
          Expanded(
            child: ListView.separated(
              itemBuilder: (_, i) => oneSearchItem(_model.listSaved[i]),
              separatorBuilder: (_, i) => const SizedBox(height: 20),
              itemCount: _model.listSaved.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget oneSearchItem(SavedSearchOne item) {
    double height = 80;
    if (item.isHide) return const SizedBox();
    return Container(
      height: height,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        // color: Colors.primaries.random(),
        borderRadius: _radios,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: _radios),
            padding: const EdgeInsets.all(8),
            child:   CachedNetworkImage(
              placeholder: (_, __) => UTI.placeHolderImage(),
              errorWidget: (_, __, ___) => UTI.noImageProduct(),
              imageUrl: item.category?.imageCategory?.name ?? "" ,
              height: 35.h,
              width: 35.w,
              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.category?.name ?? '', style: const TextStyle(fontSize: 18), maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(item.subTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                InkWell(
                  onTap: () => _model.onTapFav(item.id),
                  child: Icon(
                    item.isNotifyEnable ? Icons.notifications : Icons.notifications_none_rounded,
                    color: item.isNotifyEnable ? AppColor.primary : AppColor.primary,
                    size: 20,
                  ),
                ),
                InkWell(
                  onTap: () => _model.onTapDeleteSearch(item.id),
                  child: const Icon(Icons.delete, color: Color(0xffEE7F7F), size: 20),
                ),
              ]),
              CustomButton(
                onPressed: () => _model.onTapSearch(item, context),
                buttonText: LocaleKeys.search.tr(),
                bgColor: AppColor.primary,
                height: 30,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget expandedText({required Widget child}) => SingleChildScrollView(scrollDirection: Axis.horizontal, child: child);
}


