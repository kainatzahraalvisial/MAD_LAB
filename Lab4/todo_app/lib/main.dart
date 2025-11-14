import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To-Do List',
      theme: ThemeData(
        primaryColor: const Color(0xFFBF2A52),
        scaffoldBackgroundColor: const Color(0xFFF2E9CE),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFFD96C80)),
          bodyMedium: TextStyle(color: Color(0xFFD96C80)),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.all(const Color(0xFFBFB74B)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFBF2A52),
          titleTextStyle: TextStyle(
            color: Color(0xFFD96C80),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFBFB74B),
            foregroundColor: const Color(0xFFBF2A52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFFE6D8B5),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFBF2A52)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFBF2A52)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFBFB74B), width: 2),
          ),
        ),
      ),
      home: const TodoScreen(),
    );
  }
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _tasks = [];

  void _addTask() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        _tasks.add({
          'title': _controller.text.trim(),
          'done': false,
        });
        _controller.clear();
      });
    }
  }

  void _toggleTaskStatus(int index) {
    setState(() {
      _tasks[index]['done'] = !_tasks[index]['done'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Color(0xFFD96C80)),
                    decoration: const InputDecoration(
                      hintText: 'Enter a task',
                      hintStyle: TextStyle(color: Color(0xFFD96C80)),
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xFFE6D8B5),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: CheckboxListTile(
                      value: _tasks[index]['done'],
                      onChanged: (bool? value) => _toggleTaskStatus(index),
                      title: Text(
                        _tasks[index]['title'],
                        style: TextStyle(
                          color: _tasks[index]['done']
                              ? const Color(0xFFD96C80).withOpacity(0.6)
                              : const Color(0xFFD96C80),
                          decoration: _tasks[index]['done']
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      activeColor: const Color(0xFFBFB74B),
                      checkColor: const Color(0xFFBF2A52),
                    ),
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