import 'package:flutter/material.dart';
import 'package:flutter_app_1/data/repo/task_repo.dart';
import 'package:flutter_app_1/data/repo/task_repo_fake_impl.dart';
import 'package:flutter_app_1/data/repo/task_repo_fire_impl.dart';
import 'package:flutter_app_1/navigation/navigation.dart';
import 'package:go_router/go_router.dart';
import '../data/model/task.dart';

const IconData delete = IconData(0xe1b9, fontFamily: 'MaterialIcons');

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // final repo = TaskRepoFakeImpl();
  final repo = TaskRepoFireImpl();
  List<Task> tasks = [];

  // @override
  // void initState() {
  //   _refresh();
  //   super.initState();
  // }

  // void _refresh() {
  //   setState(() {
  //     tasks = repo.getAllTasks();
  //   });
  // }

  // void _navigateToAdd() async {
  //   final refresh = await context.pushNamed(Screen.add.name);
  //   if (refresh == true) {
  //     _refresh();
  //   }
  // }

  // void _navigateToUpdate(int id) async {
  //   final refresh = await context.pushNamed(
  //     Screen.update.name,
  //     pathParameters: {"id": id.toString()},
  //   );
  //   if (refresh == true) {
  //     _refresh();
  //   }
  // }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     floatingActionButton: FloatingActionButton(
  //       onPressed: _navigateToAdd,
  //       child: const Icon(Icons.add),
  //     ),
  //     body: ListView.builder(
  //       itemCount: tasks.length,
  //       itemBuilder: (_, index) => TaskItem(
  //         task: tasks[index],
  //         onClickItem: (task) => _navigateToUpdate(task.id!),
  //       ),
  //     ),
  //   );
  // }

  void _navigateToAdd() {
    context.pushNamed(Screen.add.name);
  }

  void _navigateToUpdate(String id) {
    context.pushNamed(Screen.update.name, pathParameters: {"id": id});
  }

  void _deleteTask(Task task) async {
    final String? id = task.docId;
    if (id == null) {
      throw Exception("doc id is null");
    }
    await repo.deleteTask(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAdd,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: repo.getAllTasks(),
        builder: (context, AsyncSnapshot<List<Task>> asyncData) {
          if (asyncData.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (asyncData.hasData) {
            final tasks = asyncData.data ?? [];
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) => TaskItem(
                task: tasks[index],
                onClickItem: (task) => _navigateToUpdate(task.docId!),
                onDelete: (task) => _deleteTask(task),
              ),
            );
          } else {
            return Center(child: Text(asyncData.error.toString()));
          }
        },
      ),
    );
  }
}

class TaskItem extends StatelessWidget {
  const TaskItem({
    super.key,
    required this.task,
    required this.onClickItem,
    required this.onDelete,
  });
  final Task task;
  final Function(Task) onClickItem;
  final Function(Task) onDelete;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // () => to do async function
      onTap: () => onClickItem(task),
      child: Card(
        margin: const EdgeInsets.all(10.0),
        child: Container(
          margin: EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title),
                  SizedBox(height: 10.0),
                  Text(task.desc),
                ],
              ),
              IconButton(
                // () => to do async function again lmao
                onPressed: () => onDelete(task),
                icon: Icon(delete),
                color: Colors.red,
                tooltip: "Delete task",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
