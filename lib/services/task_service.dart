import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TaskService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  CollectionReference get _taskRef =>
      _db.collection('users')
          .doc(_auth.currentUser!.uid)
          .collection('tasks');

  Stream<QuerySnapshot> getTasks({bool? isCompleted}) {
    var query = _taskRef.orderBy('createdAt', descending: true);

    if (isCompleted != null) {
      query = query.where('isCompleted', isEqualTo: isCompleted);
    }

    return query.snapshots();
  }

  Future<void> addTask(String title, DateTime dueDate) async {
    await _taskRef.add({
      'title': title,
      'isCompleted': false,
      'dueDate': Timestamp.fromDate(dueDate),
      'createdAt': Timestamp.now(),
    });
  }

  Future<void> updateTask(String id, String title, DateTime dueDate) async {
    await _taskRef.doc(id).update({
      'title': title,
      'dueDate': Timestamp.fromDate(dueDate),
    });
  }

  Future<void> toggleStatus(String id, bool current) async {
    await _taskRef.doc(id).update({'isCompleted': !current});
  }

  Future<void> deleteTask(String id) async {
    await _taskRef.doc(id).delete();
  }
}
