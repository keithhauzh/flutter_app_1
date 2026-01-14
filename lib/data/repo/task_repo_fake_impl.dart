import 'package:flutter_app_1/data/model/task.dart';
import 'package:flutter_app_1/data/repo/task_repo.dart';

typedef TaskMap = Map<int, Task>;

class TaskRepoFakeImpl extends TaskRepo {
  static final _instance = TaskRepoFakeImpl._internal();
  TaskMap tasks = {};
  int counter = 0;

  TaskRepoFakeImpl._internal() {
    tasks = getDummy(5);
    counter = 5;
  }

  factory TaskRepoFakeImpl() {
    return _instance;
  }

  TaskMap getDummy(int count) {
    TaskMap tasks = {};
    for (int i = 0; i < count; i++) {
      tasks[i] = Task(id: i, title: "Title $i", desc: "Description $i");
    }
    return tasks;
  }

  @override
  void add(Task task) {
    tasks[counter] = task.copy(id: counter);
    counter++;
  }

  @override
  void update(task) {
    if(task.id==null){
      throw Exception("Task id is null");
    }
    final taskId = task.id!;
    if (tasks.containsKey(taskId)) {
      // only updates
      tasks[taskId] = tasks[taskId]!.copy(title: task.title, desc: task.desc);
    } else {
      throw Exception("Task with id $taskId not found");
    }
  }

  @override
  void delete(int id) {
    tasks.remove(id);
  }

  @override
  List<Task> getAllTasks() {
    return tasks.values.toList();
  }

  @override
  Task? getTaskById(int id) {
    return tasks[id];
  }
}
