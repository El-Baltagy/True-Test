
import 'package:flutter/material.dart';

class CustomRadio extends StatelessWidget {
  final int value;
  final int groupValue;
  final bool? select;
  final void Function(int) onChanged;
  const CustomRadio({super.key, required this.value, required this.groupValue,required this.onChanged,this.select = false});
  @override
  Widget build(BuildContext context) {
    bool selected = (value == groupValue);
    return InkWell(
      onTap: () => onChanged(value),
      child: select == false
          ?
      Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(shape: BoxShape.circle,
            border: Border.all(
              color: selected ? Colors.white : Colors.black
            ),
            color: selected ? Colors.white : Colors.white),
        child: Icon(
          Icons.circle,
          size: 14.5,
          color: selected ? const Color(0xffEEBF59) : Colors.white,
        ),
      )
          :
      Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(shape: BoxShape.circle,
            border: Border.all(
                color: selected ? const Color(0xff272623) : const Color(0xff707070)
            ),
            color: selected ? const Color(0xff272623) : const Color(0xffF1F1F1)),
        child: Icon(
          Icons.circle,
          size: 14.5,
          color: selected ? const Color(0xffEEBF59) : Colors.transparent,
        ),
      ),
    );
  }
}