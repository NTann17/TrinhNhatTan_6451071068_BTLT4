import 'package:flutter/material.dart';

class PickerField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  final IconData icon;
  final String? error;

  const PickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    required this.icon,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),

        const SizedBox(height: 6),

        InkWell(
          onTap: onTap,
          child: InputDecorator(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              errorText: error,
              suffixIcon: Icon(icon),
            ),
            child: Text(
              value.isEmpty ? "Chọn $label" : value,
              style: TextStyle(
                color: value.isEmpty ? Colors.grey : Colors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }
}