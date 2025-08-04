import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/translations/locale_keys.g.dart';

class SliderMapDistance extends StatefulWidget {
  final double initValue;
  final Function(double value) onEndChange;

  const SliderMapDistance({super.key, required this.onEndChange, required this.initValue});

  @override
  State<SliderMapDistance> createState() => _SliderMapDistanceState();
}

class _SliderMapDistanceState extends State<SliderMapDistance> {
  late double _value = _min;

  @override
  void initState() {
    if (widget.initValue < _max && widget.initValue > _min) {
      _value = widget.initValue;
    }
    super.initState();
  }

  final double _max = 100;
  final double _min = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 20,
              child: Slider(
                max: _max,
                min: _min,
                value: _value,
                onChanged: _onChangeValue,
                onChangeEnd: _onEndChange,
                activeColor: AppColor.primary,
                thumbColor: AppColor.primary,
              ),
            ),
          ),
          Text("${_value.toInt()} ${LocaleKeys.km.tr()}", style: const TextStyle(color: Colors.redAccent)),
        ],
      ),
    );
  }

  void _onChangeValue(double v) {
    _value = v;
    setState(() {});
  }

  void _onEndChange(double v) {
    widget.onEndChange(v);
  }
}
