// To parse this JSON data, do
//
//     final corruptionReportsModel = corruptionReportsModelFromJson(jsonString);

class CorruptionReportsModel {
  String id;
  String description;
  String institutionName;
  String responsiblePerson;
  String responsiblePersonAddress;
  String reportPlace;
  bool shareContact;
  dynamic institution;
  String status;
  List<dynamic> corruptionReportComments;
  List<dynamic> attachments;
  List<dynamic> corruptionReportStakeholders;

  CorruptionReportsModel({
    required this.id,
    required this.description,
    required this.institutionName,
    required this.responsiblePerson,
    required this.responsiblePersonAddress,
    required this.reportPlace,
    required this.shareContact,
    required this.institution,
    required this.status,
    required this.corruptionReportComments,
    required this.attachments,
    required this.corruptionReportStakeholders,
  });

  factory CorruptionReportsModel.fromJson(Map<String, dynamic> json) =>
      CorruptionReportsModel(
        id: json["id"],
        description: json["description"],
        institutionName: json["institution_name"],
        responsiblePerson: json["responsible_person"],
        responsiblePersonAddress: json["responsible_person_address"],
        reportPlace: json["report_place"],
        shareContact: json["share_contact"],
        institution: json["institution"],
        status: json["status"],
        corruptionReportComments:
            List<dynamic>.from(json["corruptionReportComments"].map((x) => x)),
        attachments: List<dynamic>.from(json["attachments"].map((x) => x)),
        corruptionReportStakeholders: List<dynamic>.from(
            json["corruptionReportStakeholders"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "institution_name": institutionName,
        "responsible_person": responsiblePerson,
        "responsible_person_address": responsiblePersonAddress,
        "report_place": reportPlace,
        "share_contact": shareContact,
        "institution": institution,
        "status": status,
        "corruptionReportComments":
            List<dynamic>.from(corruptionReportComments.map((x) => x)),
        "attachments": List<dynamic>.from(attachments.map((x) => x)),
        "corruptionReportStakeholders":
            List<dynamic>.from(corruptionReportStakeholders.map((x) => x)),
      };
}
