import 'package:flutter/material.dart';
import 'package:flutter_app_1/data/repo/task_repo.dart';
import 'package:flutter_app_1/data/repo/task_repo_fake_impl.dart';
import 'package:flutter_app_1/data/repo/task_repo_sqlite.dart';
import 'package:flutter_app_1/navigation/navigation.dart';
import 'package:go_router/go_router.dart';
import '../data/model/task.dart';

const Icon deleteIcon = Icon(
  IconData(0xe1b9, fontFamily: 'MaterialIcons'),
  color: Color.from(alpha: 1.0, red: 1.0, green: 0.0, blue: 0.0),
);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final repo = TaskRepoSqlite();
  List<Task> tasks = [];

  @override
  void initState() {
    _refresh();
    super.initState();
  }

  void _refresh() async {
    final res = await repo.getAllTasks();
    setState(() {
      tasks = res;
    });
  }

  void _navigateToAdd() async {
    final refresh = await context.pushNamed(Screen.add.name);
    if (refresh == true) {
      _refresh();
    }
  }

  void _navigateToUpdate(int? id) async {
    final refresh = await context.pushNamed(
      Screen.update.name,
      pathParameters: {"id": id.toString()},
    );
    if (refresh == true) {
      _refresh();
    }
  }

  void _onDelete(int? id) async {
    if (id != null) {
      await repo.delete(id);
      _refresh();
    } else {
      throw Exception("the id of the task you want to delete is null bro");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAdd,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, index) => TaskItem(
          task: tasks[index],
          onClickItem: (task) => _navigateToUpdate(task.id),
          onPressDelete: (task) => _onDelete(task.id),
        ),
      ),
    );
  }
}

class TaskItem extends StatelessWidget {
  const TaskItem({
    super.key,
    required this.task,
    required this.onClickItem,
    required this.onPressDelete,
  });
  final Task task;
  final Function(Task) onClickItem;
  final Function(Task) onPressDelete;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onClickItem(task),
      child: Card(
        margin: const EdgeInsets.all(10.0),
        child: Container(
          margin: EdgeInsets.all(10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(task.title),
                  SizedBox(height: 10.0),
                  Text(task.desc),
                ],
              ),
              // IconButton() accepts Icon() for icon field
              IconButton(
                onPressed: () => onPressDelete(task),
                icon: deleteIcon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
