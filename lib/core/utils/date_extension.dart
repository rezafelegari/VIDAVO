/// DateFormatting.
extension DateFormatting on DateTime {
  /// ToYyyy/Mm/Dd.
  String toYyyyMmDd() {
    final String year = this.year.toString().padLeft(4, '0');
    final String month = this.month.toString().padLeft(2, '0');
    final String day = this.day.toString().padLeft(2, '0');
    return '$year/$month/$day';
  }
}
