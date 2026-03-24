import 'package:bai_5/models/register_form_model.dart';
import 'package:bai_5/utils/validators.dart';
import 'package:bai_5/widgets/realtime_text_field.dart';
import 'package:flutter/material.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  RegisterFormModel _form = const RegisterFormModel();

  final Set<String> _dirtyFields = <String>{};

  final FocusNode _fullNameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();

  bool _showPassword = false;
  bool _showConfirmPassword = false;
  bool _submitted = false;

  @override
  void dispose() {
    _fullNameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  bool _shouldShowError(String fieldName) {
    return _submitted || _dirtyFields.contains(fieldName);
  }

  String? get _fullNameError {
    if (!_shouldShowError('fullName')) {
      return null;
    }
    return FormValidators.validateFullName(_form.fullName);
  }

  String? get _emailError {
    if (!_shouldShowError('email')) {
      return null;
    }
    return FormValidators.validateEmail(_form.email);
  }

  String? get _passwordError {
    if (!_shouldShowError('password')) {
      return null;
    }
    return FormValidators.validatePassword(_form.password);
  }

  String? get _confirmPasswordError {
    if (!_shouldShowError('confirmPassword')) {
      return null;
    }
    return FormValidators.validateConfirmPassword(
      password: _form.password,
      confirmPassword: _form.confirmPassword,
    );
  }

  bool get _isFormValid {
    return FormValidators.validateFullName(_form.fullName) == null &&
        FormValidators.validateEmail(_form.email) == null &&
        FormValidators.validatePassword(_form.password) == null &&
        FormValidators.validateConfirmPassword(
              password: _form.password,
              confirmPassword: _form.confirmPassword,
            ) ==
            null;
  }

  void _submit() {
    setState(() {
      _submitted = true;
    });

    if (!_isFormValid) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đăng ký tài khoản thành công!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng ký tài khoản nâng cao')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RealtimeTextField(
                      label: 'Họ và tên',
                      hintText: 'Nhập họ tên đầy đủ',
                      errorText: _fullNameError,
                      focusNode: _fullNameFocus,
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {
                        setState(() {
                          _dirtyFields.add('fullName');
                          _form = _form.copyWith(fullName: value);
                        });
                      },
                      onEditingComplete: () => _emailFocus.requestFocus(),
                    ),
                    const SizedBox(height: 12),
                    RealtimeTextField(
                      label: 'Email',
                      hintText: 'example@email.com',
                      errorText: _emailError,
                      focusNode: _emailFocus,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {
                        setState(() {
                          _dirtyFields.add('email');
                          _form = _form.copyWith(email: value);
                        });
                      },
                      onEditingComplete: () => _passwordFocus.requestFocus(),
                    ),
                    const SizedBox(height: 12),
                    RealtimeTextField(
                      label: 'Mật khẩu',
                      errorText: _passwordError,
                      focusNode: _passwordFocus,
                      obscureText: !_showPassword,
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {
                        setState(() {
                          _dirtyFields.add('password');
                          _form = _form.copyWith(password: value);
                        });
                      },
                      onEditingComplete: () =>
                          _confirmPasswordFocus.requestFocus(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _showPassword = !_showPassword;
                          });
                        },
                        icon: Icon(
                          _showPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    RealtimeTextField(
                      label: 'Nhập lại mật khẩu',
                      errorText: _confirmPasswordError,
                      focusNode: _confirmPasswordFocus,
                      obscureText: !_showConfirmPassword,
                      textInputAction: TextInputAction.done,
                      onChanged: (value) {
                        setState(() {
                          _dirtyFields.add('confirmPassword');
                          _form = _form.copyWith(confirmPassword: value);
                        });
                      },
                      onEditingComplete: _submit,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _showConfirmPassword = !_showConfirmPassword;
                          });
                        },
                        icon: Icon(
                          _showConfirmPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _submit,
                      child: const Text('Tạo tài khoản'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
