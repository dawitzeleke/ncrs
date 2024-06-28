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
  List<CorruptionReportStakeholder> corruptionReportStakeholders;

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
    required this.corruptionReportStakeholders,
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
        corruptionReportStakeholders: List<CorruptionReportStakeholder>.from(
            json["corruptionReportStakeholders"]
                .map((x) => CorruptionReportStakeholder.fromMap(x))),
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
        "corruptionReportStakeholders": List<dynamic>.from(
            corruptionReportStakeholders.map((x) => x.toMap())),
      };
}

class ReportCategory {
  ParentCategory parentCategory;

  String name;

  ReportCategory({
    required this.parentCategory,
    required this.name,
  });

  factory ReportCategory.fromJson(Map<String, dynamic> json) => ReportCategory(
        parentCategory: ParentCategory.fromJson(json["parentCategory"]),
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "parentCategory": parentCategory.toJson(),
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

class CorruptionReportStakeholder {
  String id;
  Stakeholder stakeholder;

  CorruptionReportStakeholder({
    required this.id,
    required this.stakeholder,
  });

  CorruptionReportStakeholder copyWith({
    String? id,
    Stakeholder? stakeholder,
  }) =>
      CorruptionReportStakeholder(
        id: id ?? this.id,
        stakeholder: stakeholder ?? this.stakeholder,
      );

  factory CorruptionReportStakeholder.fromMap(Map<String, dynamic> json) =>
      CorruptionReportStakeholder(
        id: json["id"],
        stakeholder: Stakeholder.fromMap(json["stakeholder"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "stakeholder": stakeholder.toMap(),
      };
}

class Stakeholder {
  String id;
  String name;
  String code;

  Stakeholder({
    required this.id,
    required this.name,
    required this.code,
  });

  Stakeholder copyWith({
    String? id,
    String? name,
    String? code,
  }) =>
      Stakeholder(
        id: id ?? this.id,
        name: name ?? this.name,
        code: code ?? this.code,
      );

  factory Stakeholder.fromMap(Map<String, dynamic> json) => Stakeholder(
        id: json["id"],
        name: json["name"],
        code: json["code"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "code": code,
      };
}
