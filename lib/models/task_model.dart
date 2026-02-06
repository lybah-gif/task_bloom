import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String title;
  final bool isCompleted;
  final DateTime dueDate;

  TaskModel({
    required this.id,
    required this.title,
    required this.isCompleted,
    required this.dueDate,
  });

  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskModel(
      id: doc.id,
      title: data['title'],
      isCompleted: data['isCompleted'],
      dueDate: (data['dueDate'] as Timestamp).toDate(),
    );
  }
}
