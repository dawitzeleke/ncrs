class ReportCategorieModel {
  String id;
  String name;
  List<ChildCategory> childCategories;

  ReportCategorieModel({
    required this.id,
    required this.name,
    required this.childCategories,
  });

  factory ReportCategorieModel.fromJson(Map<String, dynamic> json) =>
      ReportCategorieModel(
        id: json["id"],
        name: json["name"],
        childCategories: List<ChildCategory>.from(
            json["childCategories"].map((x) => ChildCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "childCategories":
            List<dynamic>.from(childCategories.map((x) => x.toJson())),
      };
}

class ChildCategory {
  String id;
  String name;
  String description;

  ChildCategory({
    required this.id,
    required this.name,
    required this.description,
  });

  factory ChildCategory.fromJson(Map<String, dynamic> json) => ChildCategory(
        id: json["id"],
        name: json["name"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
      };
}
