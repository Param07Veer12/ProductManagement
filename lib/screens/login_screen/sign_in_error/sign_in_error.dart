class SignInError implements Exception {
  final String message;

  const SignInError([this.message = "Username or Password is Incorrect."]);

  factory SignInError.fromStatus(String statusCode, String errorMessage) {
    switch (statusCode) {
      case "0":
        return SignInError(errorMessage);
      default:
        return const SignInError();
    }
  }
}