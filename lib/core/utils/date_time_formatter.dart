import 'package:intl/intl.dart';

class DateTimeFormatter {
  const DateTimeFormatter._();

  static String format(DateTime dateTime, String localeCode) {
    final DateFormat format = DateFormat('dd MMM, hh:mm a', localeCode);
    return format.format(dateTime);
  }
}
