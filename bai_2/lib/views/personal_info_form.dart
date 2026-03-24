import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();

  String gender = "Nam";
  String maritalStatus = "Độc thân";
  double income = 15;

  bool isValid = false;

  void validateForm() {
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() {
      isValid = valid;
    });
  }

  void submit() {
    if (isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lưu thông tin thành công")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FORM THÔNG TIN CÁ NHÂN"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: isValid ? submit : null,
        child: const Icon(Icons.save),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: validateForm,
          child: ListView(
            children: [
              // Tên
              CustomTextField(
                label: "Họ và tên",
                controller: nameController,
                validator: Validators.validateRequired,
              ),

              const SizedBox(height: 16),

              // Tuổi
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                validator: Validators.validateAge,
                decoration: InputDecoration(
                  labelText: "Tuổi",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Dropdown giới tính
              DropdownButtonFormField<String>(
                value: gender,
                decoration: InputDecoration(
                  labelText: "Giới tính",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: ["Nam", "Nữ", "Khác"]
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              // Radio tình trạng hôn nhân
              const Text("Tình trạng hôn nhân"),
              RadioListTile(
                title: const Text("Độc thân"),
                value: "Độc thân",
                groupValue: maritalStatus,
                onChanged: (value) {
                  setState(() {
                    maritalStatus = value!;
                  });
                },
              ),
              RadioListTile(
                title: const Text("Kết hôn"),
                value: "Kết hôn",
                groupValue: maritalStatus,
                onChanged: (value) {
                  setState(() {
                    maritalStatus = value!;
                  });
                },
              ),
              RadioListTile(
                title: const Text("Ly hôn"),
                value: "Ly hôn",
                groupValue: maritalStatus,
                onChanged: (value) {
                  setState(() {
                    maritalStatus = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              // Slider thu nhập
              Text("Mức thu nhập: ${income.toInt()} tr VND"),
              Slider(
                value: income,
                min: 0,
                max: 30,
                divisions: 30,
                label: income.toString(),
                onChanged: (value) {
                  setState(() {
                    income = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('0-5 triệu', style: TextStyle(fontSize: 12)),
                  Text('6-10 triệu', style: TextStyle(fontSize: 12)),
                  Text('11-20 triệu', style: TextStyle(fontSize: 12)),
                  Text('21-30 triệu', style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}