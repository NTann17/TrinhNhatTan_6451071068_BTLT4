import 'package:flutter/material.dart';
import '../models/booking_model.dart';
import '../utils/booking_validator.dart';
import '../widgets/picker_field.dart';

class BookingView extends StatefulWidget {
  const BookingView({super.key});

  @override
  State<BookingView> createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String? selectedService;

  String? dateError;

  final List<String> services = [
    "Kiểm tra tổng quát",
    "Dịch vụ 2",
    "Dịch vụ 3"
  ];

  // ===== PICK DATE =====
  Future<void> pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    setState(() {
      selectedDate = picked;
      dateError = BookingValidator.validateDate(picked);
    });
  }

  // ===== PICK TIME =====
  Future<void> pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    setState(() {
      selectedTime = picked;
    });
  }

  void submit() {
    final error = BookingValidator.validateDate(selectedDate);

    if (error != null) {
      setState(() {
        dateError = error;
      });
      return;
    }

    final booking = BookingModel(
      date: selectedDate!,
      time: selectedTime?.format(context) ?? "",
      service: selectedService ?? "",
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Đặt lịch thành công")),
    );

    print(booking.date);
    print(booking.time);
    print(booking.service);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ĐẶT LỊCH HẸN"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== DATE =====
            PickerField(
              label: "Chọn ngày",
              value: selectedDate == null
                  ? ""
                  : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
              icon: Icons.calendar_today,
              error: dateError,
              onTap: pickDate,
            ),

            const SizedBox(height: 16),

            // ===== TIME =====
            PickerField(
              label: "Chọn giờ",
              value: selectedTime?.format(context) ?? "",
              icon: Icons.access_time,
              onTap: pickTime,
            ),

            const SizedBox(height: 16),

            // ===== SERVICE =====
            DropdownButtonFormField<String>(
              value: selectedService,
              decoration: InputDecoration(
                labelText: "Chọn dịch vụ",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              items: services
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedService = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // ===== BUTTON =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Xác nhận Đặt lịch"),
              ),
            )
          ],
        ),
      ),
    );
  }
}