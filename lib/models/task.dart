class Task {
  String id;
  String title;
  String description;
  DateTime deadline;
  String priority; // Tinggi, Sedang, Rendah
  bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    required this.priority,
    this.isDone = false,
  });
}