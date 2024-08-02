class ChangepasswordMutation {
  static const String changepasswordMutation = r'''
    mutation updatePassword($input: UpdatePasswordInput!) {
      updatePassword(input: $input) {
        status
      }
    }
  ''';
}
