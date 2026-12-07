
extension StringInitialsExtension on String {
  String get initials {
    List<String> names = split(" ");
    String initials = "";

    int numWords = names.length > 2 ? 2 : names.length; // use at most two names

    for (int i = 0; i < numWords; i++) {
      String initial = names[i][0].toUpperCase();
      initials += initial;
    }

    return initials;
  }


}

extension NumberManipulate on double{

  double toPositive(){
    return this < 0 ? this * -1 : this;
  }

  String toDebit(){
    return (isNegative ? "" : this).toString();
  }

  String toCredit(){
    return (isNegative ? this * -1 : "").toString();
  }
}

extension DateOnlyCompare on DateTime {
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  bool isToday() {
    final now = DateTime.now();
    return isSameDay(now);
  }

  bool isYesterday() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return isSameDay(yesterday);
  }

  bool isThisWeek() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1)); // Monday
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    final dateOnly = DateTime(year, month, day);
    final startOnly = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
    final endOnly = DateTime(endOfWeek.year, endOfWeek.month, endOfWeek.day, 23, 59, 59);
    return dateOnly.isAfter(startOnly.subtract(const Duration(seconds: 1))) &&
        dateOnly.isBefore(endOnly.add(const Duration(seconds: 1)));
  }

  bool isThisMonth() {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }
}
