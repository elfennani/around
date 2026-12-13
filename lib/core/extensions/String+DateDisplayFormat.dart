import 'package:intl/intl.dart';

extension DateDisplayFormat on String {
  String toDisplayFormat() {
    return DateFormat('MMM dd, yyyy • HH:mm').format(DateTime.parse(this));
  }
}