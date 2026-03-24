class FormValidators {
  const FormValidators._();

  static String? validateFullName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return 'Vui lòng nhập họ và tên';
    }
    if (trimmed.length < 3) {
      return 'Họ và tên phải có ít nhất 3 ký tự';
    }
    return null;
  }

  static String? validateEmail(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return 'Vui lòng nhập email';
    }

    final emailRegex = RegExp('^[\\w\\-.]+@([\\w-]+\\.)+[\\w-]{2,4}\$');
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Email không đúng định dạng';
    }
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) {
      return 'Vui lòng nhập mật khẩu';
    }
    if (value.length < 8) {
      return 'Mật khẩu phải có ít nhất 8 ký tự';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Mật khẩu cần ít nhất 1 chữ in hoa';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Mật khẩu cần ít nhất 1 chữ thường';
    }
    if (!RegExp(r'\d').hasMatch(value)) {
      return 'Mật khẩu cần ít nhất 1 chữ số';
    }
    if (!RegExp(r'[!@#\$%^&*(),.?\":{}|<>]').hasMatch(value)) {
      return 'Mật khẩu cần ít nhất 1 ký tự đặc biệt';
    }
    return null;
  }

  static String? validateConfirmPassword({
    required String password,
    required String confirmPassword,
  }) {
    if (confirmPassword.isEmpty) {
      return 'Vui lòng nhập lại mật khẩu';
    }
    if (password != confirmPassword) {
      return 'Mật khẩu xác nhận không trùng khớp';
    }
    return null;
  }
}
