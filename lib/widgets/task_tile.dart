import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../utils/app_colors.dart';

IconData getTaskIcon(String title) {
  final lower = title.toLowerCase();

  if (lower.contains('meet')) return Icons.people_rounded;
  if (lower.contains('call')) return Icons.call_rounded;
  if (lower.contains('shop')) return Icons.shopping_bag_rounded;
  if (lower.contains('study')) return Icons.menu_book_rounded;
  if (lower.contains('design')) return Icons.brush_rounded;

  return Icons.check_circle_outline_rounded;
}

class TaskTile extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: task.isCompleted
            ? AppColors.cardYellow
            : AppColors.cardMint,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            getTaskIcon(task.title),
            size: 28,
            color: AppColors.darkText,
          ),
          const SizedBox(width: 12),

          /// Task Title & Date
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: AppColors.darkText,
                  ),
                  child: Text(task.title),
                ),
                Text(
                  'Due ${task.dueDate.day}/${task.dueDate.month}',
                  style: const TextStyle(fontSize: 11, color: AppColors.lightText),
                ),
              ],
            ),
          ),

          /// Checkbox
          Checkbox(
            value: task.isCompleted,
            onChanged: (_) => onToggle(),
            activeColor: AppColors.primary,
          ),

          /// Edit
          IconButton(
            icon: const Icon(Icons.edit_rounded, size: 20),
            onPressed: onEdit,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          
          const SizedBox(width: 8),

          /// Delete
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 20),
            onPressed: onDelete,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}
