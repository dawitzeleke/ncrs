class GetReportQuery {
  static dynamic getreport() {
    return '''
query
{
  my_reports
  {
 reportCategory
 {
    parentCategory{
        name
    }
    description
    name
 }
    id
      created_at
      is_corruption
      first_name
      father_name
      grand_father_name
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
    	  corruptionReportStakeholders {
    id
    stakeholder {
        id
        name
      code

    }
}
      
    
    
  }
}


 ''';
  }
}
