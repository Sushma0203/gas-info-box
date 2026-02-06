import 'package:intl/intl.dart';

class DateTimeUtils {
  static String getMonthAndDate(DateTime dateTime) {
    String dateTIme = DateFormat('MMM d').format(dateTime);
    return dateTIme;
  }

  static String chatTime(String datetime, {bool showTimeOnly = false}) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    DateTime dateToCheck = DateTime.parse(datetime).toLocal();
    DateTime checkDate =
        DateTime(dateToCheck.year, dateToCheck.month, dateToCheck.day);

    // Format time with AM/PM
    String timeFormat =
        DateFormat('h:mm a').format(dateToCheck); // e.g. 3:45 PM

    if (showTimeOnly) {
      return timeFormat;
    } else {
      if (checkDate == today) {
        return timeFormat;
      } else {
        return getMonthAndDate(
            dateToCheck); // Keep your existing date format method
      }
    }
  }
}
