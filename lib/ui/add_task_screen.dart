import 'package:flutter/material.dart';
import 'package:flutter_app_1/data/model/task.dart';
import 'package:flutter_app_1/data/repo/task_repo_fake_impl.dart';
import 'package:flutter_app_1/data/repo/task_repo_fire_impl.dart';
import 'package:go_router/go_router.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final repo = TaskRepoFireImpl();
  String _title = "", _desc = "";
  String? _titleError, _descError;

  void _onTitleChanged(String value) {
    setState(() {
      _title = value;
      _titleError != null;
    });
  }

  void _onDescChanged(String value) {
    setState(() {
      _desc = value;
      _descError = null;
    });
  }

  void _onAddPressed() async {
    if(_title.isEmpty) {
      setState(() {
        _titleError = "Title cannot be empty";
      });
      return;
    }

    if(_desc.isEmpty) {
      setState(() {
        _descError = "Description cannot be empty";
      });
      return;
    }

    final task = Task(title: _title, desc: _desc);
    await repo.addTask(task);
    context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Todo")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            onChanged: (value) => _onTitleChanged(value),
            decoration: InputDecoration(
              hintText: "Enter Title",
              errorText: _titleError,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0)
              )
            ),
          ),
          SizedBox(height: 10.0),
          TextField(
            onChanged: (value) => _onDescChanged(value),
            decoration: InputDecoration(
              hintText: "Enter Description",
              errorText: _descError,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0)
              )
            ),
          ),
          SizedBox(height: 10.0),
          FilledButton(
            onPressed: _onAddPressed,
            child: Text("Add")
          )
        ],
      )
    );
  }
}
