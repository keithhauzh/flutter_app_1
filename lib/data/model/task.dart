class Task {
  int? id;
  final String title;
  final String desc;
  final int priority;
  final bool status;

  static const TABLE_NAME = "tasks";

  Task({
    this.id,
    required this.title,
    required this.desc,
    this.status = false,
    this.priority = 0,
  });

  Task copy({
    int? id,
    String? title,
    String? desc,
    bool? status,
    int? priority,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      status: status ?? this.status,
      priority: priority ?? this.priority,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "desc": desc,
      "status": status ? 1 : 0,
      "priority": priority,
    };
  }

  static Task fromMap(Map<String, dynamic> map) {
    return Task(
      id: map["id"] ?? 0,
      title: map["title"] ?? "",
      desc: map["desc"] ?? "",
      priority: map["priority"] ?? 0,
      status: (map["status"] == 1) ? true : false,
    );
  }

  @override
  String toString() {
    return "Task($id, $title, $desc, $status, $priority)";
  }
}
