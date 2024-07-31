class ForgotMutation {
  static const String forgot = r'''
mutation($input: ResendOtpInput!) {
  forgotPassword(input: $input) {
status
  }
}


 ''';
}

class ResetMutation {
  static const String reset = r'''
mutation($input: ResetPasswordInput!) {
  resetPassword(input: $input) {
    status
  }
}


 ''';
}
