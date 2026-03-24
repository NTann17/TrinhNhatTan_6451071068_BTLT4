import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _obscurePassword = true;

  bool isChecked = false;
  bool isValid = false;

  void validateForm() {
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() {
      isValid = valid && isChecked;
    });
  }

  void submit() {
    if (isValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Đăng ký thành công")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng Ký Tài Khoản"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: validateForm,
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Họ tên
              CustomTextField(
                label: "Họ và tên",
                controller: fullNameController,
                validator: Validators.validateRequired,
              ),

              const SizedBox(height: 16),

              // Email
              CustomTextField(
                label: "Email",
                controller: emailController,
                validator: Validators.validateEmail,
              ),

              const SizedBox(height: 16),

              // Password
              CustomTextField(
                label: "Mật khẩu",
                obscureText: _obscurePassword,
                controller: passwordController,
                validator: Validators.validateRequired,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Checkbox
              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                      validateForm();
                    },
                  ),
                  const Expanded(
                    child: Text("Tôi đồng ý với các Điều khoản & Chính sách"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isValid ? submit : null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text("Đăng Ký"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
