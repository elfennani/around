import 'package:shared_preferences/shared_preferences.dart';

enum TimeFilter { today, week, month, all }

extension TimeFilterExtension on TimeFilter {
  String get key => switch (this) {
    TimeFilter.today => "1-day",
    TimeFilter.week => "7-days",
    TimeFilter.month => "31-days",
    TimeFilter.all => "all",
  };

  String get label => switch (this) {
    TimeFilter.today => "In 24 hours",
    TimeFilter.week => "In 7 days",
    TimeFilter.month => "In the next month",
    TimeFilter.all => "All Upcoming",
  };

  Duration get duration => switch (this) {
    TimeFilter.today => Duration(days: 1),
    TimeFilter.week => Duration(days: 7),
    TimeFilter.month => Duration(days: 31),
    TimeFilter.all => Duration.zero,
  };
}

extension TimeFilterPref on SharedPreferences {
  TimeFilter getTimeFilter() {
    final value = getString("time_filter");

    return switch (value) {
      "1-day" => TimeFilter.today,
      "7-days" => TimeFilter.week,
      "31-days" => TimeFilter.month,
      _ => TimeFilter.all,
    };
  }

  Future<void> setTimeFilter(TimeFilter timeFilter) {
    return setString("time_filter", timeFilter.key);
  }
}
