class CorruptionReportsModel {
  ReportCategory? reportCategory;
  String id;
  DateTime createdAt;
  bool isCorruption;
  String? firstName;
  String? fatherName;
  String? grandFatherName;
  String description;
  String institutionName;
  String responsiblePerson;
  String responsiblePersonAddress;
  String reportPlace;
  bool shareContact;
  dynamic institution;
  String status;

  CorruptionReportsModel({
    required this.reportCategory,
    required this.id,
    required this.createdAt,
    required this.isCorruption,
    required this.firstName,
    required this.fatherName,
    required this.grandFatherName,
    required this.description,
    required this.institutionName,
    required this.responsiblePerson,
    required this.responsiblePersonAddress,
    required this.reportPlace,
    required this.shareContact,
    required this.institution,
    required this.status,
  });

  factory CorruptionReportsModel.fromJson(Map<String, dynamic> json) =>
      CorruptionReportsModel(
        reportCategory: json["reportCategory"] == null
            ? null
            : ReportCategory.fromJson(json["reportCategory"]),
        id: json["id"],
        createdAt: DateTime.parse(json["created_at"]),
        isCorruption: json["is_corruption"],
        firstName: json["first_name"],
        fatherName: json["father_name"],
        grandFatherName: json["grand_father_name"],
        description: json["description"],
        institutionName: json["institution_name"],
        responsiblePerson: json["responsible_person"],
        responsiblePersonAddress: json["responsible_person_address"],
        reportPlace: json["report_place"],
        shareContact: json["share_contact"],
        institution: json["institution"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "reportCategory": reportCategory?.toJson(),
        "id": id,
        "created_at": createdAt.toIso8601String(),
        "is_corruption": isCorruption,
        "first_name": firstName,
        "father_name": fatherName,
        "grand_father_name": grandFatherName,
        "description": description,
        "institution_name": institutionName,
        "responsible_person": responsiblePerson,
        "responsible_person_address": responsiblePersonAddress,
        "report_place": reportPlace,
        "share_contact": shareContact,
        "institution": institution,
        "status": status,
      };
}

class ReportCategory {
  ParentCategory parentCategory;
  String description;
  String name;

  ReportCategory({
    required this.parentCategory,
    required this.description,
    required this.name,
  });

  factory ReportCategory.fromJson(Map<String, dynamic> json) => ReportCategory(
        parentCategory: ParentCategory.fromJson(json["parentCategory"]),
        description: json["description"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "parentCategory": parentCategory.toJson(),
        "description": description,
        "name": name,
      };
}

class ParentCategory {
  String name;

  ParentCategory({
    required this.name,
  });

  factory ParentCategory.fromJson(Map<String, dynamic> json) => ParentCategory(
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
      };
}
