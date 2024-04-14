class SignupQueryMutation {
  static const String register = r'''
mutation register($input: RegisterInput!) {
  register(input: $input) {
    token
    status
  }
}


 ''';
}
