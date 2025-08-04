import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shop/app/extensions/context_get_x.dart';

class ExpandedText extends StatefulWidget {
  final String text;

  const ExpandedText({super.key, required this.text});

  @override
  State<ExpandedText> createState() => _ExpandedTextState();
}

class _ExpandedTextState extends State<ExpandedText> {
  bool showAll = false;

  String get currentText {
    if (showAll || widget.text.length < 50) return widget.text;
    return "${widget.text.substring(0, 50)}";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => showAll = !showAll),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            color: Colors.transparent,
            // alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 8, top: showAll ? 8:20),
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: context.width * .7,
                  maxHeight: context.height*.27,
                ),

                  child: SingleChildScrollView(
                    child: Text(
                            currentText,
                            maxLines: showAll?99:1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white),
                          ),
                  )),
            ),
          ),
        ],
      ),
    );
  }
}
