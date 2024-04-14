class SignInQueryMutation {
  static const String login = r'''
mutation($input: LoginInput) {
  login(input: $input) {
    token
       user {
        id
        is_active
    }
  }
}


 ''';
}
