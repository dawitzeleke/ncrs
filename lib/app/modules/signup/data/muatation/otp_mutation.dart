class OTPQueryMutation {
  static const String otp = r'''
mutation($input: VerifyOtpInput!) {
  verifyOtp(input: $input) {
    status
  }
}


 ''';
}
