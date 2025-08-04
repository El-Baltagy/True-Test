import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/form_builder/form_builder.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/base_filter_data.dart';
import 'package:shop/modules/add_edit_filter/views/filter_v2/filter_v2_view_model.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/translations/locale_keys.g.dart';

class FilterHomeScreenV2 extends StatefulWidget {
  final Categoree category;
  final BaseFilterData? initFilterData;

  const FilterHomeScreenV2({super.key, required this.category, this.initFilterData});

  @override
  State<FilterHomeScreenV2> createState() => _FilterHomeScreenV2State();
}

class _FilterHomeScreenV2State extends State<FilterHomeScreenV2> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final FilterV2ViewModel _model = FilterV2ViewModel(widget.category, _refresh, initFilterData: widget.initFilterData);

  @override
  void initState() {
    _model.init();
    super.initState();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _model.dispose();
    _notifierInt.dispose();
    super.dispose();
  }
  final ValueNotifier<int>_notifierInt=  ValueNotifier<int>( 1);
  @override
  Widget build(BuildContext context) {
    // return SizedBox();
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if(didPop)return ;
        _model.onTapBack();
      },
      child: Scaffold(
        body: AppBodyTemplateWidget(
          onBack: _model.onTapBack,
          title: _model.title,
          child: filterBody(),
        ),
      ),
    );
  }

  Widget filterBody() {
    return _model.isBodyLoading
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            child: Column(
              children: [
                FormBuilder(
                  notifierInt: _notifierInt,
                  isFilterPage: true,
                  controllers: _model.getAllControllers,
                  onConfirm: _model.onConfirmForm,
                  title: LocaleKeys.searchFilter.tr(),
                  button: saveSearch(),
                ),
                // saveSearch(),
                // const SizedBox(height: 20),
              ],
            ),
          );
  }

  Widget saveSearch() {

    if (_model.saveLoading) return loadingWidget();
    return Expanded(child: CustomButton(buttonText: LocaleKeys.saveFilter.tr(), onPressed: _model.onTapSaveFilter));
  }
}
