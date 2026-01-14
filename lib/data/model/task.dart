import 'package:flutter_app_1/data/model/extra.dart';

class Task {
  int? id;
  String? docId;
  final String title;
  final String desc;
  final bool status;
  Extra? extra;

  Task({
    this.id,
    this.docId,
    required this.title,
    required this.desc,
    this.status = false,
    this.extra,
  }) {
    extra = Extra.random();
  }

  Task copy({
    int? id,
    String? docId,
    String? title,
    String? desc,
    bool? status,
  }) {
    return Task(
      id: id ?? this.id,
      docId: docId ?? this.docId,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      status: status ?? this.status,
      extra: extra,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "desc": desc,
      "status": status,
      "extra": extra?.toMap(),
    };
  }

  static Task fromMap(Map<String, dynamic> map) {
    return Task(
      title: map["title"] ?? "",
      desc: map["desc"] ?? "",
      status: map["status"] ?? false,
      extra: Extra.fromMap(map["extra"] ?? {}),
    );
  }

  @override
  String toString() {
    return "Task($id, $title, $desc, $status)";
  }
}
