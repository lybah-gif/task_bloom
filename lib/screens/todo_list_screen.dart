import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/task_service.dart';
import '../services/auth_service.dart';
import '../widgets/task_tile.dart';
import '../models/task_model.dart';
import '../utils/app_colors.dart';
import 'add_task_screen.dart';

enum Filter { all, pending, completed, near }

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final _taskService = TaskService();
  final _authService = AuthService();
  Filter selected = Filter.all;

  Widget buildFilter(String text, Filter value) {
    final isSelected = selected == value;
    return ChoiceChip(
      label: Text(text),
      selected: isSelected,
      selectedColor: AppColors.cardMint,
      onSelected: (_) => setState(() => selected = value),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('TaskBloom 🌿'),
        backgroundColor: Color(0xFF2E8B8B),
     centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await _authService.logout();
              if (mounted) {
                Navigator.of(context).pushReplacementNamed('/');
              }
            },
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.pushNamed(context, '/add'),
        label: const Text('Add Task', style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                buildFilter('All', Filter.all),
                const SizedBox(width: 8),
                buildFilter('Pending', Filter.pending),
                const SizedBox(width: 8),
                buildFilter('Done', Filter.completed),
                const SizedBox(width: 8),
                buildFilter('Near Due', Filter.near),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _taskService.getTasks(
                isCompleted: (selected == Filter.pending)
                    ? false
                    : (selected == Filter.completed ? true : null),
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(child: Text('Error loading tasks'));
                }

                var tasks = snapshot.data?.docs
                        .map((d) => TaskModel.fromFirestore(d))
                        .toList() ??
                    [];

                if (selected == Filter.near) {
                  final now = DateTime.now();
                  final nearDate = now.add(const Duration(days: 3));
                  tasks = tasks.where((t) {
                    return t.dueDate.isAfter(now.subtract(const Duration(hours: 1))) &&
                        t.dueDate.isBefore(nearDate);
                  }).toList();
                }

                if (tasks.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.spa_outlined, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text('No tasks here 🌱',
                            style: TextStyle(color: Colors.grey, fontSize: 18)),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: tasks.length,
                  itemBuilder: (_, i) => TaskTile(
                    task: tasks[i],
                    onToggle: () => _taskService.toggleStatus(
                        tasks[i].id, tasks[i].isCompleted),
                    onDelete: () => _taskService.deleteTask(tasks[i].id),
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddTaskScreen(taskToEdit: tasks[i]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
