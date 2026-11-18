class Member {
  final int id;
  final String firstName;
  final String middleName;
  final String lastName;
  final String preferredName;
  final String title;

  Member({
    required this.id,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.preferredName,
    required this.title,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['id'] ?? 0, // this should be an exception if 0
      firstName: json['firstName'] ?? 'No Name',
      middleName: json['middleName'] ?? '',
      lastName: json['lastName'] ?? '',
      preferredName:
          json['preferredName'] ??
          '${json['firstName']} ${json['lastNameName']}',
      title: json['title'] ?? 'No Title',
    );
  }
}
