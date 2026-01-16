import 'package:flutter/material.dart';
import 'package:flutter_app_1/data/model/task.dart';
import 'package:flutter_app_1/data/repo/task_repo_fake_impl.dart';
import 'package:flutter_app_1/data/repo/task_repo_sqlite.dart';
import 'package:go_router/go_router.dart';

class UpdateTaskScreen extends StatefulWidget {
  final String id;
  const UpdateTaskScreen({super.key, required this.id});

  @override
  State<UpdateTaskScreen> createState() => _UpdateTaskScreen();
}

class _UpdateTaskScreen extends State<UpdateTaskScreen> {
  final repo = TaskRepoSqlite();
  Task? task;
  final titleController = TextEditingController();
  final descController = TextEditingController();
  int? taskId = 0;
  String? _titleError, _descError;

  @override
  void initState() {
    _init();
    super.initState();
  }

  void _init() async {
    task = await repo.getTaskById(widget.id);
    if (task != null) {
      setState(() { // we need set state here so after async operation the ui knows to update
        titleController.text = task!.title;
        descController.text = task!.desc;
        taskId = task!.id;
      });
    }
  }

  void _onUpdatePressed() async {
    if (titleController.text.isEmpty) {
      setState(() {
        _titleError = "Title cannot be empty";
      });
      return;
    }
    if (descController.text.isEmpty) {
      setState(() {
        _descError = "Description cannot be empty";
      });
      return;
    }
    task = Task(
      id: taskId,
      title: titleController.text,
      desc: descController.text,
    );
    await repo.updateTask(task!);
    context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update task")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.all(16.0),
            child: TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter title",
                errorText: _titleError,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ),

          Container(
            margin: const EdgeInsets.all(16.0),
            child: TextField(
              controller: descController,
              decoration: InputDecoration(
                hintText: "Enter description",
                errorText: _descError,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ),

          FilledButton(
            onPressed: () => _onUpdatePressed(),
            child: Text("Save changes"),
          ),
        ],
      ),
    );
  }
}
