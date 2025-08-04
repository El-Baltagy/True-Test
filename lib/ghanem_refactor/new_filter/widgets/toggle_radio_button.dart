import 'package:flutter/material.dart';

class ToggleRadioButton extends StatefulWidget {
  final List<String> items;
  final String? initValue;
  final Function(String? index) onChange;

  const ToggleRadioButton({super.key, required this.items, required this.onChange, this.initValue});

  @override
  State<ToggleRadioButton> createState() => _ToggleRadioButtonState();
}

class _ToggleRadioButtonState extends State<ToggleRadioButton> {
  late String? currentValue = widget.initValue;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: widget.items
            .map((e) => Row(
                  children: [
                    Radio(
                        visualDensity: const VisualDensity(horizontal: VisualDensity.minimumDensity, vertical: VisualDensity.minimumDensity),
                        value: e,
                        groupValue: currentValue,
                        onChanged: (v) {
                          currentValue = v;
                          widget.onChange(currentValue);
                          setState(() {});
                        }),
                    Text(e),
                    const SizedBox(width:25),
                  ],
                ))
            .toList(),
      ),
    );
  }
}
