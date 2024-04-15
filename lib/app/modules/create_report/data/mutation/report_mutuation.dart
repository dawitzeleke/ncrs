class ReportMutation {
  static const String report = r'''
    mutation($input: CorruptionReportCreateInput!) {
      createCorruptionReport(input: $input) {
        id
      }
    }
  ''';
}
