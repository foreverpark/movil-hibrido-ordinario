class MemberDto {
  final String? id;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String? preferredFirstName;
  final String mainEmail;
  final String? secondaryEmail;
  final DateTime commencementDate;
  final DateTime? endDate;
  final DateTime? contractStartDate;
  final DateTime? contractEndDate;
  final double? payRate;
  final String? payFrequency;
  final String? managerId;
  final String? teamId;
  final List<dynamic>? contactMethods;
  final bool active;

  MemberDto({
    required this.id,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.preferredFirstName,
    required this.mainEmail,
    required this.secondaryEmail,
    required this.commencementDate,
    required this.endDate,
    required this.contractStartDate,
    required this.contractEndDate,
    required this.payRate,
    required this.payFrequency,
    required this.managerId,
    required this.teamId,
    required this.contactMethods,
    required this.active,
  });

  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'middleName': middleName,
    'lastName': lastName,
    'preferredFirstName': preferredFirstName,
    'mainEmail': mainEmail,
    'secondaryEmail': secondaryEmail,
    'commencementDate': commencementDate.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'contractStartDate': contractStartDate?.toIso8601String(),
    'contractEndDate': contractEndDate?.toIso8601String(),
    'payRate': ?payRate,
    'payFrequency': ?payFrequency,
    'manager_id': managerId,
    'team_id': ?teamId,
    'contactMethods': ?contactMethods,
    'active': active,
  };
}
