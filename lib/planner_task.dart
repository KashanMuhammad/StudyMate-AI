class PlannerTask {
  final String id;
  final String title;
  final String description;
  final String subject;
  final String priority;
  final DateTime dueDate;
  final bool isCompleted;

  PlannerTask({
    required this.id,
    required this.title,
    required this.description,
    required this.subject,
    required this.priority,
    required this.dueDate,
    required this.isCompleted,
  });

  factory PlannerTask.fromJson(
      String id,
      Map<String, dynamic> json,
      ) {
    return PlannerTask(
      id: id,
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      subject: json["subject"] ?? "",
      priority: json["priority"] ?? "Medium",
      dueDate: DateTime.parse(json["dueDate"]),
      isCompleted: json["isCompleted"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "description": description,
      "subject": subject,
      "priority": priority,
      "dueDate": dueDate.toIso8601String(),
      "isCompleted": isCompleted,
    };
  }
}