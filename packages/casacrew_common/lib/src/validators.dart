final RegExp emailRegex = RegExp(
  r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
);

final RegExp passwordRegex = RegExp(
  r'(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$%^&*()_+{}|:"<>,.?/~`]).{8,}',
);

bool isValidEmail(String email) => emailRegex.hasMatch(email);

bool isValidPassword(String password) =>
    password.isNotEmpty &&
    password.length >= 8 &&
    passwordRegex.hasMatch(password);
