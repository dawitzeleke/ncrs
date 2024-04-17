class GetReportQuery {
  static dynamic getreport(int first, int page) {
    return '''
query
{
  corruption_reports(page: $page, first:$first)
  {
 
    data
    {
      id
      description
      institution_name
      responsible_person
      responsible_person_address
      report_place
      share_contact
      institution
      {
        id
        name
        description
      }
      status
      corruptionReportComments
      {
        id
        message
      }
      attachments
      corruptionReportStakeholders
      {
        id
        stakeholder
        {
          id
          name
        }
      }
    }
    
  }
}

 ''';
  }
}
