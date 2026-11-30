class Team {
  final int id;
  final int? parentId;
  final String title;
  final String description;
  final int? responsibleId;
  final DateTime lastUpdated;
  final bool? active;
  final DateTime startDate;
  final DateTime? endDate;

  Team({
    required this.id,
    required this.parentId,
    required this.title,
    required this.description,
    required this.responsibleId,
    required this.lastUpdated,
    required this.active,
    required this.startDate,
    required this.endDate,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] ?? 0,
      parentId: json['parentId'] ?? 0,
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? '',
      responsibleId: json['responsibleId'] ?? 0,
      lastUpdated: DateTime.tryParse(json['lastUpdated'] ?? '') ?? DateTime(0),
      active: json['active'] ?? false,
      startDate: DateTime.tryParse(json['startDate'] ?? '') ?? DateTime(0),
      endDate: DateTime.tryParse(json['endDate'] ?? '') ?? DateTime(0),
    );
  }
}
