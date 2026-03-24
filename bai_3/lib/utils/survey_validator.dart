class SurveyValidator {
  static String? validateInterest(List<String> interests) {
    return validateInterests(interests);
  }

  static String? validateInterests(List<String> interests) {
    if (interests.isEmpty) {
      return "Vui lòng chọn ít nhất 1 sở thích";
    }
    return null;
  }

  static String? validateSatisfaction(String? satisfaction) {
    if (satisfaction == null) {
      return "Vui lòng chọn mức độ hài lòng";
    }
    return null;
  }
}