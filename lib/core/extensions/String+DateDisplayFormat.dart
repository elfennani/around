import 'package:intl/intl.dart';

extension DateStringDisplayFormat on String {
  String toDisplayFormat() {
    return DateFormat('MMM dd, yyyy • HH:mm').format(DateTime.parse(this));
  }
}

extension DateDisplayFormat on DateTime {
  String toDisplayFormat() {
    return DateFormat('MMM dd, yyyy • HH:mm').format(this);
  }
}