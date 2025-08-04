import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/controller.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/drop_down_currency.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

class DynamicDTextFieldWidgetHandler {
  static Widget? icon(DynamicDTextFieldType type) {
    IconData? icon = _getIcon(type);
    if (icon == null) return null;
    return Icon(icon);
  }
  static String  getTitle(DynamicDTextFieldType type) {
    switch (type) {
      case DynamicDTextFieldType.price:
        return LocaleKeys.price.tr();
      case DynamicDTextFieldType.productName:
        return LocaleKeys.name.tr();
      case DynamicDTextFieldType.year:
        return LocaleKeys.year.tr();
      case DynamicDTextFieldType.oldPrice:
        return LocaleKeys.oldPrice.tr();
      case DynamicDTextFieldType.whatsNumber:
        return LocaleKeys.whatsAppNumber.tr();
      case DynamicDTextFieldType.description:
        return LocaleKeys.description.tr();
      case DynamicDTextFieldType.phoneNumber:
        return LocaleKeys.mobileNumber.tr();
      default:
        return "";
    }
  }
  static String  getTitle2(DynamicDTextFieldType type) {
    switch (type) {
      case DynamicDTextFieldType.price:
        return LocaleKeys.hintNumbers.tr();
      case DynamicDTextFieldType.productName:
        return LocaleKeys.hintName.tr();
      case DynamicDTextFieldType.year:
        return LocaleKeys.hintYear.tr();
      case DynamicDTextFieldType.oldPrice:
        return LocaleKeys.hintNumbers.tr();
      case DynamicDTextFieldType.whatsNumber:
        return "";
      case DynamicDTextFieldType.description:
        return LocaleKeys.hintDesc.tr();
      default:
        return "";
    }
  }


  static String? getPrefixText(DynamicDTextFieldType type) {
    switch (type) {
      // case DynamicDTextFieldType.price:
      //   return "₺  ";
      // case DynamicDTextFieldType.oldPrice:
      //   return "₺  ";
      case DynamicDTextFieldType.whatsNumber:
        return "${DynamicWidgetsKeys.staticCode} ";
      default:
        return null;
    }
  }

  // static Widget? getSuffixIcon(DynamicDTextFieldType type) {
  //   if (type == DynamicDTextFieldType.price) {
  //     return Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 5),
  //       color: AppColor.primary,
  //       child: DropDownCurrency(onChange: (_) {}),
  //     );
  //   }
  //   String? txt = getSuffixText(type);
  //   if (txt == null) return null;
  //   return SizedBox(width: 10, child: Center(child: Text(txt)));
  // }

  static String? getSuffixText(DynamicDTextFieldType type) {
    switch (type) {
      case DynamicDTextFieldType.price:
        return CloneSettings.priceIcon;
      case DynamicDTextFieldType.oldPrice:
        return CloneSettings.priceIcon;
      case DynamicDTextFieldType.whatsNumber:
        return "💬 ";
      case DynamicDTextFieldType.phoneNumber:
        return "💬 ";
      case DynamicDTextFieldType.description:
        return "📜";
      case DynamicDTextFieldType.productName:
        return "🛒";
      case DynamicDTextFieldType.year:
        return "✍️";
      case DynamicDTextFieldType.optionText:
        return "❕";
      case DynamicDTextFieldType.optionNumber:
        return "✍️";
    }
  }

  static TextInputType? getKeyBoardType(DynamicDTextFieldType type) {
    switch (type) {
      case DynamicDTextFieldType.price:
        return TextInputType.numberWithOptions(decimal: true);
      case DynamicDTextFieldType.productName:
        return TextInputType.text;
      case DynamicDTextFieldType.year:
        return TextInputType.datetime;
      case DynamicDTextFieldType.oldPrice:
        return TextInputType. numberWithOptions(decimal: true);
      case DynamicDTextFieldType.whatsNumber:
        return TextInputType.number;
      case DynamicDTextFieldType.phoneNumber:
        return TextInputType.number;
      case DynamicDTextFieldType.description:
        return TextInputType.multiline;
      case DynamicDTextFieldType.optionText:
        return TextInputType.text;
      case DynamicDTextFieldType.optionNumber:
        return TextInputType.number;
    }
  }

  static List<TextInputFormatter>? getInputFormatters(DynamicDTextFieldType type) {
    List<TextInputFormatter>? numbers = [FilteringTextInputFormatter.digitsOnly];
    switch (type) {
      case DynamicDTextFieldType.productName:
        return [ProductNameFormatter()];
        // return [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s\-]', unicode: true))];
        // return [FilteringTextInputFormatter.allow(RegExp(r'^[\p{L}\p{N}_\-\s]+$', unicode: true))];
      case DynamicDTextFieldType.price:
        return [...numbers, CurrencyInputFormatter()];

      case DynamicDTextFieldType.oldPrice:
        return [...numbers, CurrencyInputFormatter()];

      case DynamicDTextFieldType.year:
        return numbers;
      case DynamicDTextFieldType.whatsNumber:
        return [...numbers, PhoneNumberTextInputFormatter()];
      case DynamicDTextFieldType.optionNumber:
        return numbers;
      default:
        return null;
    }
  }

  static String? reverse(DynamicDTextFieldType type, String? txt) {
    switch (type) {
      case DynamicDTextFieldType.price:
         return txt?.replaceAll(",", "");
      case DynamicDTextFieldType.oldPrice:
        return txt?.replaceAll(",", "");
      case DynamicDTextFieldType.whatsNumber:
        return txt?.replaceAll(RegExp(r'[()\-\s]+'), '');
      default:
        return txt;
    }
  }

  static int? getMaxLine(DynamicDTextFieldType type) {
    switch (type) {
      case DynamicDTextFieldType.description:
        return 8;
      default:
        null;
    }
    return null;
  }

  // ========== privet =============
  static IconData? _getIcon(DynamicDTextFieldType type) {
    switch (type) {
      case DynamicDTextFieldType.price:
        return Icons.monetization_on_outlined;
      case DynamicDTextFieldType.productName:
        return null;
      case DynamicDTextFieldType.year:
        return Icons.timelapse;
      default:
        return null;
    }
  }
}

class CurrencyInputFormatter extends TextInputFormatter {

    @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.selection.baseOffset == 0) {
      return newValue;
    }
    double value = double.parse(newValue.text);
    // final oCcy = NumberFormat.currency(locale: "en_EG", name: '',decimalDigits: 0,
    // customPattern: "#,###.#"
    // );
     final oCcy = NumberFormat("#,###", "en_US");
    // String newText = formatter.format(value );
    String newText = oCcy.format(value);
    return newValue.copyWith(text: newText, selection: TextSelection.collapsed(offset: newText.length));
  }
}

class PhoneNumberTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // Get the new text value
    String newText = newValue.text;

    // Remove all non-digit characters from the text
    String digits = newText.replaceAll(RegExp(r'[^\d]'), '');

    // Format the text as a phone number
    String formattedText = '';

    for (int i = 0; i < digits.length; i++) {
      if (i == 0) {
        formattedText = '(${digits[i]}';
      } else if (i == 3) {
        formattedText += ') ${digits[i]}';
      } else if (i == 6) {
        formattedText += '-${digits[i]}';
      } else {
        formattedText += digits[i];
      }
    }

    // Return the new text value
    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
class ProductNameFormatter extends TextInputFormatter {
  final RegExp _allowedChars = RegExp(r'[\p{L}\p{N}_\-\s]', unicode: true);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final filtered = newValue.text.characters.where((c) => _allowedChars.hasMatch(c)).join();
    final selectionIndex = filtered.length;

    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}
