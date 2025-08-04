import 'package:flutter/material.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/states.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/sub_catigory.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_images_row/dynamic_images_row.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_images_row/dynamic_images_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_button.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/multi_selection/multi_selection.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/multi_selection/multi_selection_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/normal_Text_field.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/price_type.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/type_price_widget.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/radio_button_dynamic/dynamic_radio_button_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/radio_button_dynamic/radio_button_dynamic.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
 import 'dynamic_video/dynamic_video_controller.dart';
import 'dynamic_video/dynamic_video_row.dart';

enum WidgetType { textField, locationButton, radioButton, multiSelection, singleSelection, images, video, priceInfo }

class DynamicWidgetsManager {
  static Widget get(BaseDynamicWidgetController controller,{Widget? widgetRadioButton}) {
    // return SizedBox();

     switch (controller.type) {
        /// done
        case WidgetType.textField:

         return ProductNameWidget(controller: controller as DynamicDTextFieldController,
         widgetRadioButton: widgetRadioButton,
         );

        /// done
        case WidgetType.singleSelection:

         return _getSingle(controller as SingleDynamicController);

        /// done
        case WidgetType.priceInfo:

        return TypePriceWidget(controller: controller as DynamicPriceInfoController);

     /// done
       case WidgetType.radioButton:
         // return SizedBox();
         return DynamicRadioButtonWidget(controller: controller as DynamicRadioButtonController);

     /// done
       case WidgetType.multiSelection:
          return _getMulti(controller as MultiDynamicController);
     /// done
      case WidgetType.locationButton:
         return DynamicLocationButton(controller: controller as DynamicLocationButtonController);

     /// done
      case WidgetType.images:

        return DynamicImagesRow(controller: controller as DynamicImagesController);

      case WidgetType.video:
        // return const SizedBox();
        return DynamicVideoRow(controller: controller as DynamicVideoController);

    }
  }

  static Widget _getMulti(MultiDynamicController controller) {
    switch ((controller).typeMultiSelection) {
      case MultiSelectionType.option1:
        return DynamicMultiSelectionWidget<AttrOptions>(controller: controller as MultiDynamicController<AttrOptions>);
    }
  }

  static Widget _getSingle(SingleDynamicController controller) {
    switch ((controller).typeSingleSelection) {
      case SingleSelectionType.category:
        return DynamicSingleSelectionWidget<Categoree>(controller: controller as SingleDynamicController<Categoree>);
      case SingleSelectionType.subCategory:
        return DynamicSingleSelectionWidget<SubCategory>(controller: controller as SingleDynamicController<SubCategory>);
      case SingleSelectionType.brands:
        return DynamicSingleSelectionWidget<Brandee>(controller: controller as SingleDynamicController<Brandee>);
      case SingleSelectionType.state:
        return DynamicSingleSelectionWidget<StateResponse>(controller: controller as SingleDynamicController<StateResponse>);
      case SingleSelectionType.option:
        return DynamicSingleSelectionWidget<AttrOptions>(controller: controller as SingleDynamicController<AttrOptions>);
      case SingleSelectionType.stringg:
        return DynamicSingleSelectionWidget<String>(controller: controller as SingleDynamicController<String>);
      case SingleSelectionType.status:
        return DynamicSingleSelectionWidget<Status>(controller: controller as SingleDynamicController<Status>);
      case SingleSelectionType.priceType:
        return DynamicSingleSelectionWidget<PriceTypeModel>(controller: controller as SingleDynamicController<PriceTypeModel>);
      case SingleSelectionType.subBrand:
        return DynamicSingleSelectionWidget<Brandee>(controller: controller as SingleDynamicController<Brandee>);
    }
  }
}
