import 'package:flutter/material.dart';

class LoadingDialog extends StatefulWidget {
  final Future Function()? onTap;

  const LoadingDialog({super.key, this.onTap});

  @override
  State<LoadingDialog> createState() => _LoadingDialogState();
}

class _LoadingDialogState extends State<LoadingDialog> {
  @override
  void initState() {
    if (widget.onTap != null) {
      widget.onTap!().then((value) {
        if (mounted) Navigator.pop(context);
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
      },
      child: Container(
        width: MediaQuery.of(context).size.width * .8,
        // height: 200,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
        child: const SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(height: 30),
              CircularProgressIndicator(),
              SizedBox(height: 30),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
