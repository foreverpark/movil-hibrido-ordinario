class Team {
  final String id;
  final String name;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? updatedBy;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? managerId;
  final String? parentId;
  final bool active;

  Team({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.updatedBy,
    required this.startDate,
    required this.endDate,
    required this.managerId,
    required this.parentId,
    required this.active,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['_id'] ?? '',
      name: json['name'] ?? 'No Name',
      description: json['description'],
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime(0),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime(0),
      updatedBy: json['updated_by'],
      startDate: DateTime.tryParse(json['startDate'] ?? ''),
      endDate: DateTime.tryParse(json['endDate'] ?? ''),
      managerId: json['manager_id'],
      parentId: json['parent_id'],
      active: json['active'] ?? false,
    );
  }
}
