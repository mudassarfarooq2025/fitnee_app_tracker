class Activity {
  int? id;
  DateTime date;
  String type;
  int steps;
  int durationMinutes;
  double calories;
  String notes;

  Activity({
    this.id,
    required this.date,
    required this.type,
    this.steps = 0,
    this.durationMinutes = 0,
    this.calories = 0.0,
    this.notes = '',
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'date': date.toIso8601String(),
    'type': type,
    'steps': steps,
    'durationMinutes': durationMinutes,
    'calories': calories,
    'notes': notes,
  };

  factory Activity.fromMap(Map<String, dynamic> m) => Activity(
    id: m['id'],
    date: DateTime.parse(m['date']),
    type: m['type'],
    steps: m['steps'],
    durationMinutes: m['durationMinutes'],
    calories: m['calories'],
    notes: m['notes'],
  );
}
