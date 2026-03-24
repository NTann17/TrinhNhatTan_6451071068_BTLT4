import 'package:flutter/material.dart';
import '../models/survey_model.dart';
import '../utils/survey_validator.dart';
import '../widgets/interest_checkbox_group.dart';

class SurveyView extends StatefulWidget {
  const SurveyView({super.key});

  @override
  State<SurveyView> createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {
  final Map<String, bool> _interestMap = {
    "Phim ảnh": false,
    "Thể thao": false,
    "Âm nhạc": false,
    "Du lịch": false,
  };

  String? _satisfaction;
  final TextEditingController _noteController = TextEditingController();

  String? _interestError;
  String? _satisfactionError;

  List<String> get selectedInterests =>
      _interestMap.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();

  void _handleInterestChange(String key, bool value) {
    setState(() {
      _interestMap[key] = value;
      _interestError = null;
    });
  }

  void _submit() {
    final interestError = SurveyValidator.validateInterests(selectedInterests);
    final satisfactionError = SurveyValidator.validateSatisfaction(_satisfaction);

    if (interestError != null || satisfactionError != null) {
      setState(() {
        _interestError = interestError;
        _satisfactionError = satisfactionError;
      });
      return;
    }

    final survey = SurveyModel(
      interests: selectedInterests,
      satisfaction: _satisfaction!,
      note: _noteController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Gửi khảo sát thành công")),
    );

    print(survey.interests);
    print(survey.satisfaction);
    print(survey.note);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Khảo Sát"),
        centerTitle: true,
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.send),
              label: const Text("Gửi khảo sát"),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // ===== INTEREST =====
            const Row(
              children: [
                Icon(Icons.interests),
                SizedBox(width: 8),
                Text(
                  "Sở thích",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            InterestCheckboxGroup(
              data: _interestMap,
              onChanged: _handleInterestChange,
            ),

            if (_interestError != null)
              Text(_interestError!, style: const TextStyle(color: Colors.red)),

            const SizedBox(height: 20),

            // ===== RADIO =====
            const Row(
              children: [
                Icon(Icons.sentiment_satisfied_alt),
                SizedBox(width: 8),
                Text(
                  "Mức độ hài lòng",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            RadioListTile<String>(
              title: const Text("Hài lòng"),
              secondary: const Icon(Icons.sentiment_very_satisfied),
              value: "Hài lòng",
              groupValue: _satisfaction,
              toggleable: true,
              onChanged: (value) {
                setState(() {
                  _satisfaction = value;
                  if (value != null) {
                    _satisfactionError = null;
                  }
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("Bình thường"),
              secondary: const Icon(Icons.sentiment_neutral),
              value: "Bình thường",
              groupValue: _satisfaction,
              toggleable: true,
              onChanged: (value) {
                setState(() {
                  _satisfaction = value;
                  if (value != null) {
                    _satisfactionError = null;
                  }
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("Không hài lòng"),
              secondary: const Icon(Icons.sentiment_very_dissatisfied),
              value: "Không hài lòng",
              groupValue: _satisfaction,
              toggleable: true,
              onChanged: (value) {
                setState(() {
                  _satisfaction = value;
                  if (value != null) {
                    _satisfactionError = null;
                  }
                });
              },
            ),

            if (_satisfactionError != null)
              Text(_satisfactionError!, style: const TextStyle(color: Colors.red)),

            const SizedBox(height: 20),

            // ===== NOTE =====
            const Row(
              children: [
                Icon(Icons.edit_note),
                SizedBox(width: 8),
                Text(
                  "Ghi chú",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.notes),
                hintText: "Nhập ghi chú...",
              ),
            ),

            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}