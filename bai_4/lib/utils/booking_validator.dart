class BookingValidator {
  static String? validateDate(DateTime? date) {
    if (date == null) return "Vui lòng chọn ngày";

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (date.isBefore(today)) {
      return "Ngày không hợp lệ (trong quá khứ)";
    }
    return null;
  }
}