class HabitModel {
  final String emoji;
  final String name;
  final String goal;
  final String frequency;
  final int color;

  HabitModel({
    required this.emoji,
    required this.name,
    required this.goal,
    required this.frequency,
    required this.color,
  });

  Map<String, dynamic> toJson() {
    return {
      'emoji': emoji,
      'name': name,
      'Goal': goal,
      'frequency': frequency,
      'color': color,
    };
  }

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      emoji: json['emoji'] ?? '',
      name: json['name'] ?? '',
      goal: json['Goal'] ?? '',
      frequency: json['frequency'] ?? '',
      color: json['color'] ?? 0xFF2196F3,
    );
  }
}
