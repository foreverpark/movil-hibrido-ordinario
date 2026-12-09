class TeamDto {
  final String? id;
  final String name;
  final String? description;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? managerId;
  final String? parentId;
  final bool active;

  TeamDto({
    required this.id,
    required this.name,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.managerId,
    required this.parentId,
    required this.active,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'description': description,
    'startDate': startDate?.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'manager_id': managerId,
    'parent_id': parentId,
    'active': active,
  };
}
