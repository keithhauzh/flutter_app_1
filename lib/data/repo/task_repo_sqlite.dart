import 'package:flutter_app_1/data/db/task_db.dart';
import 'package:flutter_app_1/data/model/task.dart';

class TaskRepoSqlite {
  final db = TaskDb();
  static final TaskRepoSqlite _instance = TaskRepoSqlite._internal();
  TaskRepoSqlite._internal();

  factory TaskRepoSqlite() {
    return _instance;
  }

  Future<List<Task>> getAllTasks() async {
    final mapOfTask = await db.getAllTasks();
    return mapOfTask
        .map((Map<String, dynamic> value) => Task.fromMap(value))
        .toList();
  }

  // return type is a list because presumably any data return from sqlite is a list
  //
  // here, since we're getting task by id, we can just access the
  // first task (which would be the only task)
  Future<Task> getTaskById(String id) async {
    final mapOfTask = await db.getTaskById(id);
    final taskList = mapOfTask
        .map((Map<String, dynamic> value) => Task.fromMap(value))
        .toList();
    if (taskList.isNotEmpty) {
      return taskList.first;
    } else {
      throw Exception("list of tasks return is empty");
    }
  }

  Future<int> createTask(Task task) async {
    final createdTask = await db.createTask(task);
    return createdTask;
  }

  Future<int> updateTask(Task task) async {
    print("task has reached updatedTask, woohoo! ${task.id}");
    final updatedTask = await db.updateTask(task);
    return updatedTask;
  }

  Future<int> delete(int id) async {
    final deletedTask = await db.delete(id);
    return deletedTask;
  }
}
