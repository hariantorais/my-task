import 'package:flutter/material.dart';
import 'package:todo_app/models/task.dart';
import 'package:todo_app/widgets/task_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [];
  final TextEditingController _controller = TextEditingController();

  void _addTask(String title){
    setState(() {
      _tasks.add(Task(title: title));
    });
    _controller.clear();
  }

  void _toggleTask(int index){
    setState(() {
      _tasks[index].toggleDone();
    });
  }

  void _deleteTask(int index){
    setState(() {
      _tasks.removeAt(index);
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo List"),),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: "Masukkan task ...",
                    border: OutlineInputBorder()
                  ),
                )),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: (){
                  if(_controller.text.isNotEmpty){
                    _addTask(_controller.text);
                  }
                }, child: const Text("Tambah"))
              ],
            ),
          ),
          Expanded(child: ListView.builder(
            itemCount: _tasks.length,
            itemBuilder: (context, index){
              return TaskItem(
                task: _tasks[index],
                onToggle: () => _toggleTask(index),
                onDelete: () => _deleteTask(index),
              );
            },
          ),)
        ],
      ),
    );
  }
}
