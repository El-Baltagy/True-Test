import 'package:intl/intl.dart';

class NumbersToShort {
  static String convertNumToShort(int number) {
    number = _roundToNearestHundred(number);

    if (number == 0) return '0';

     var res = NumberFormat.compactCurrency(
      decimalDigits: 2,
      symbol: '',
    ).format(number).replaceAll('.00', '').replaceAll('٫٠٠', '');
     print("res($res)");
    return res;
  }

  static int _roundToNearestHundred(int number) {
    // 1099 => 1000
    // 1100 => 1100
    if (number < 1000) return number;
    String numberStr = number.toString();
    String firstTwoDigits = numberStr.substring(0, 2);
    String result = firstTwoDigits.padRight(numberStr.length, '0');
    return int.tryParse(result) ?? 0;
  }
}
