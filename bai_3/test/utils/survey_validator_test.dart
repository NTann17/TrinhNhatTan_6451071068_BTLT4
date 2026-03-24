import 'package:flutter_test/flutter_test.dart';
import 'package:bai_3/utils/survey_validator.dart';

void main() {
  group('SurveyValidator.validateInterest', () {
    test('returns error when interest list is empty', () {
      final result = SurveyValidator.validateInterest([]);

      expect(result, 'Vui lòng chọn ít nhất 1 sở thích');
    });

    test('returns null when at least one interest is selected', () {
      final result = SurveyValidator.validateInterest(['Âm nhạc']);

      expect(result, isNull);
    });
  });
}
