import 'package:flutter/material.dart';

class InterestCheckboxGroup extends StatelessWidget {
  final Map<String, bool> data;
  final Function(String, bool) onChanged;

  const InterestCheckboxGroup({
    super.key,
    required this.data,
    required this.onChanged,
  });

  IconData _iconForInterest(String interest) {
    switch (interest) {
      case "Phim ảnh":
        return Icons.movie;
      case "Thể thao":
        return Icons.sports_soccer;
      case "Âm nhạc":
        return Icons.music_note;
      case "Du lịch":
        return Icons.travel_explore;
      default:
        return Icons.check_box_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: data.keys.map((key) {
        return CheckboxListTile(
          title: Text(key),
          secondary: Icon(_iconForInterest(key)),
          value: data[key],
          onChanged: (value) {
            onChanged(key, value ?? false);
          },
        );
      }).toList(),
    );
  }
}