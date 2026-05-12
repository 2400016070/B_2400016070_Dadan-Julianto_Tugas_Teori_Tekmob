import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';

class DetailTaskScreen extends StatefulWidget {
  final Task task;
  const DetailTaskScreen({super.key, required this.task});

  @override
  State<DetailTaskScreen> createState() => _DetailTaskScreenState();
}

class _DetailTaskScreenState extends State<DetailTaskScreen> {
  late Task currentTask;

  @override
  void initState() {
    super.initState();
    currentTask = widget.task;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tugas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              
              final updatedTask = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddTaskScreen(task: currentTask)),
              );
              if (updatedTask != null && updatedTask is Task) {
                setState(() => currentTask = updatedTask);
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(currentTask.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Deadline: ${currentTask.deadline.day}/${currentTask.deadline.month}/${currentTask.deadline.year}'),
              const Divider(height: 30),
              const Text('Deskripsi:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(currentTask.description),
              const Spacer(),
              
              Card(
                child: SwitchListTile(
                  title: const Text("Status Selesai"),
                  subtitle: Text(currentTask.isDone ? "Selesai" : "Belum Selesai"),
                  value: currentTask.isDone,
                  onChanged: (bool value) {
                    setState(() => currentTask.isDone = value);
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, 'delete'),
                      style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                      child: const Text('Hapus Tugas'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context, currentTask),
                      child: const Text('Simpan Status'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}