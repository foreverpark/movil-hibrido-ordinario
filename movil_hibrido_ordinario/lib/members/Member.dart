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
  final Member? manager;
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
    required this.manager,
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
      manager: json['manager'] == null
          ? null
          : Member.fromJson(json['manager']),
      active: json['active'] ?? false,
    );
  }
}
