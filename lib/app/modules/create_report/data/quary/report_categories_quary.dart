class GetReportCategoriesQuery {
  static dynamic getreportcategories() {
    return '''
query MyQuery {

  all_report_categories(parent_report_category_id: null) {
    id
    name
    childCategories {
      id
      name
      description
    }
  }


}

 ''';
  }
}
