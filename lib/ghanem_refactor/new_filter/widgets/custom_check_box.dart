import 'package:flutter/material.dart';
import 'package:shop/app/utils/app_palette.dart';

class CustomCheckbox extends StatefulWidget {
  final bool? initValue;
  final Function(bool value) onChanged;
  const CustomCheckbox({super.key, required this.onChanged, this.initValue});

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> {
  late bool value = widget.initValue ?? false;
  double size = 40;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        value = !value;
        setState(() {});
        widget.onChanged(value);
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: !value ? Border.all(color: Colors.grey.shade500, width: 1) : null,
          color: value ? AppColor.primary : Colors.transparent,
        ),
        child: value ? Icon(Icons.check, size: size * .9, color: Colors.white) : null,
      ),
    );
  }
}
