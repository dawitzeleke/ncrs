class ResendOTPQueryMutation {
  static const String resenddotp = r'''
mutation($input: ResendOtpInput!) {
  resendOtp(input: $input) {
    status
  }
}


 ''';
}
