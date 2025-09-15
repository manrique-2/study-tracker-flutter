import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '📚 Study Tracker',
      theme: ThemeData.dark(),
      home: const StudyTracker(),
    );
  }
}

class StudyTracker extends StatefulWidget {
  const StudyTracker({super.key});

  @override
  State<StudyTracker> createState() => _StudyTrackerState();
}

class _StudyTrackerState extends State<StudyTracker> {
  final List<Map<String, dynamic>> _tasks = [];
  final TextEditingController _controller = TextEditingController();

  void _addTask() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _tasks.add({"title": _controller.text.trim(), "done": false});
      _controller.clear();
    });
  }

  void _toggleTask(int index) {
    setState(() {
      _tasks[index]["done"] = !_tasks[index]["done"];
    });
  }

  void _clearTasks() {
    setState(() {
      _tasks.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = _tasks.where((t) => t["done"] == false).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('📚 Study Tracking'),
        actions: [
          IconButton(icon: const Icon(Icons.delete), onPressed: _clearTasks),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Tienes $pendingCount tareas pendientes"),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: "Tema de estudio",
                    ),
                  ),
                ),
                IconButton(icon: const Icon(Icons.add), onPressed: _addTask),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: _tasks.length,
                itemBuilder: (context, index) {
                  final task = _tasks[index];
                  return ListTile(
                    title: Text(
                      task["title"],
                      style: TextStyle(
                        decoration: task["done"]
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: task["done"] ? Colors.grey : Colors.white,
                      ),
                    ),
                    onTap: () => _toggleTask(index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
