class Validators {
  static String? validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Không được để trống";
    }
    return null;
  }

  static String? validateAge(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Tuổi không được để trống";
    }
    final age = int.tryParse(value);
    if (age == null || age <= 0) {
      return "Tuổi phải > 0";
    }
    return null;
  }
}
