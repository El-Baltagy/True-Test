import 'package:flutter/material.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/radio_button_dynamic/dynamic_radio_button_controller.dart';

import 'active_not_active_widget.dart';

class DynamicRadioButtonWidget extends StatefulWidget {
  final DynamicRadioButtonController controller;

  const DynamicRadioButtonWidget({super.key, required this.controller});

  @override
  State<DynamicRadioButtonWidget> createState() => _DynamicRadioButtonWidgetState();
}

class _DynamicRadioButtonWidgetState extends State<DynamicRadioButtonWidget> {
  @override
  Widget build(BuildContext context) {
    // return ;
    return DynamicRadioButton(onChange: widget.controller.onChange2,
      selectedValue:widget.controller.selectedValue,);
  }

  // ===============================
  @override
  void initState() {
    /// default current date is active => 1 not active => 0
    // print('currentData currentData ${widget.controller.currentData}');
    print('currentData currentData ${widget.controller.selectedValue}');
    // widget.controller.currentData ?? 1;
    widget.controller.init();
    widget.controller.addListener(() {
      if (mounted) setState(() {});
    });
    super.initState();
  }
}
