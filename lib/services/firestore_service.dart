import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Task>> getTasks(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => Task.fromFirestore(doc)).toList());
  }

  Future<void> addTask(String uid, Task task) {
    return _db.collection('users').doc(uid).collection('tasks').add(task.toFirestore());
  }

  Future<void> updateTask(String uid, Task task) {
    return _db.collection('users').doc(uid).collection('tasks').doc(task.id).update(task.toFirestore());
  }

  Future<void> deleteTask(String uid, String taskId) {
    return _db.collection('users').doc(uid).collection('tasks').doc(taskId).delete();
  }
}
