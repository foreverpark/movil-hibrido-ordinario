import 'package:movil_hibrido_ordinario/teams/Team.dart';

class Member {
  final String id;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String? preferredFirstName;
  final String? preferredLastName;
  final String title;
  final String mainEmail;
  final String? secondaryEmail;
  final DateTime commencementDate;
  final DateTime? endDate;
  final DateTime? contractStartDate;
  final DateTime? contractEndDate;
  final String? employmentType;
  final String? arrangementType;
  final double? payRate;
  final String? payFrequency;
  final Team? team;
  final Member? manager;
  final List<dynamic> contactMethods;
  final String? updatedBy;
  final bool active;

  Member({
    required this.id,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.preferredFirstName,
    required this.preferredLastName,
    required this.title,
    required this.mainEmail,
    required this.secondaryEmail,
    required this.commencementDate,
    required this.endDate,
    required this.contractStartDate,
    required this.contractEndDate,
    required this.employmentType,
    required this.arrangementType,
    required this.payRate,
    required this.payFrequency,
    required this.team,
    required this.manager,
    required this.contactMethods,
    required this.updatedBy,
    required this.active,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['_id'] ?? '',
      firstName: json['firstName'] ?? 'No Name',
      middleName: json['middleName'],
      lastName: json['lastName'] ?? '',
      preferredFirstName: json['preferredFirstName'],
      preferredLastName: json['preferredLastName'],
      title: json['title'] ?? 'No Title',
      mainEmail: json['mainEmail'] ?? '',
      secondaryEmail: json['secondaryEmail'],
      commencementDate:
          DateTime.tryParse(json['commencementDate'] ?? '') ?? DateTime(0),
      endDate: DateTime.tryParse(json['endDate'] ?? ''),
      contractStartDate: DateTime.tryParse(json['contractStartDate'] ?? ''),
      contractEndDate: DateTime.tryParse(json['contractEndDate'] ?? ''),
      employmentType: json['employmentType'],
      arrangementType: json['arrangementType'],
      payRate: (json['payRate'] as num?)?.toDouble(),
      payFrequency: json['payFrequency'],
      team: json['team'] == null ? null : Team.fromJson(json['team']),
      manager: json['manager'] == null
          ? null
          : Member.fromJson(json['manager']),
      contactMethods: json['contactMethods'] ?? [],
      updatedBy: json['updated_by'],
      active: json['active'] ?? false,
    );
  }
}
