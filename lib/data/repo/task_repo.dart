import 'package:flutter_app_1/data/model/task.dart';

typedef TaskMap = Map<int, Task>;

abstract class TaskRepo {
  void add(Task task) {}
  void update(Task task){}
  List<Task> getAllTasks();
  Task? getTaskById(int id);
  void delete(int id);
}
