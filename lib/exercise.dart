class Exercise {
  String name;
  String type;
  String muscle;
  String difficulty;
  String instructions;

  Exercise({
    required this.name,
    required this.type,
    required this.muscle,
    required this.difficulty,
    required this.instructions,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      muscle: json['muscle'] ?? '',
      difficulty: json['difficulty'] ?? '',
      instructions: json['instructions'] ?? '',
    );
  }
}
