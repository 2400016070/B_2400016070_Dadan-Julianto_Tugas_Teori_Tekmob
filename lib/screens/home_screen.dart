import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'detail_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  List<Task> tasks = [
    Task(
      id: '1',
      title: 'Tugas Pemrograman Flutter',
      description: 'Membuat aplikasi Reminder Tugas menggunakan Flutter.',
      deadline: DateTime(2026, 5, 25, 23, 59),
      priority: 'Tinggi',
    ),
    Task(
      id: '2',
      title: 'Tugas Basis Data',
      description: 'Membuat ERD dan normalisasi untuk proyek perpustakaan.',
      deadline: DateTime(2026, 5, 20, 23, 59),
      priority: 'Sedang',
      isDone: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminder Tugas'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Halo, Mahasiswa!\nJangan lupa selesaikan tugas hari ini 💪',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                ActionChip(
                  label: const Text('Semua'), 
                  onPressed: () {}, 
                  backgroundColor: Colors.blue[100]
                ),
                const SizedBox(width: 8),
                ActionChip(label: const Text('Belum Selesai'), onPressed: () {}),
                const SizedBox(width: 8),
                ActionChip(label: const Text('Selesai'), onPressed: () {}),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: tasks.isEmpty 
              ? const Center(child: Text('Tidak ada tugas.'))
              : ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      elevation: 2,
                      child: ListTile(
                        leading: Icon(
                          task.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                          color: task.isDone ? Colors.green : Colors.grey,
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.isDone ? TextDecoration.lineThrough : null,
                            fontWeight: FontWeight.w600,
                            color: task.isDone ? Colors.grey : Colors.black,
                          ),
                        ),
                        subtitle: Text(
                          'Deadline: ${task.deadline.day}/${task.deadline.month}/${task.deadline.year}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () async {
                          
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailTaskScreen(task: task),
                            ),
                          );

                          
                          if (result == 'delete') {
                            setState(() {
                              tasks.removeAt(index);
                            });
                          } else if (result != null && result is Task) {
                            setState(() {
                              tasks[index] = result;
                            });
                          }
                        },
                      ),
                    );
                  },
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        onPressed: () async {
          
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTaskScreen()),
          );

          if (result != null && result is Task) {
            setState(() {
              tasks.add(result);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}