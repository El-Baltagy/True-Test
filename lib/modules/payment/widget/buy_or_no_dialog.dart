import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../translations/locale_keys.g.dart';
import 'button_dialog.dart';

class BuyOrNoDialog extends StatelessWidget {
  final Function(bool buyNow) onConfirm;

  const BuyOrNoDialog({super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
       onConfirm(false);
      },
      child: Container(
        width: MediaQuery.of(context).size.width * .8,
        // height: 200,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(LocaleKeys.confirmBuy.tr()),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ButtonDialog(normal: true, txt: LocaleKeys.yes.tr(), onTap: () => onConfirm(true)),
                  const SizedBox(width: 20),
                  ButtonDialog(normal: false, txt: LocaleKeys.no.tr(), onTap: () => onConfirm(false)),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
