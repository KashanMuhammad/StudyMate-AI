import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  //=========================
  // SUBJECTS
  //=========================

  Future<void> addSubject({
    required String subjectName,
    required String instructor,
  }) async {
    await _firestore.collection('subjects').add({
      'userId': _auth.currentUser!.uid,
      'subjectName': subjectName,
      'instructor': instructor,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getSubjects() {
    return _firestore
        .collection('subjects')
        .where('userId', isEqualTo: _auth.currentUser!.uid)
        .snapshots();
  }

  Future<void> deleteSubject(String id) async {
    await _firestore.collection('subjects').doc(id).delete();
  }

  //=========================
  // NOTES
  //=========================

  Future<void> addNote({
    required String subjectId,
    required String subjectName,
    required String title,
    required String note,
  }) async {
    await _firestore.collection('notes').add({
      'userId': _auth.currentUser!.uid,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'title': title,
      'note': note,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getNotes() {
    return _firestore
        .collection('notes')
        .where('userId', isEqualTo: _auth.currentUser!.uid)
        .snapshots();
  }


  Future<void> updateNote({
    required String documentId,
    required String title,
    required String note,
  }) async {
    await _firestore.collection('notes').doc(documentId).update({
      'title': title,
      'note': note,
    });
  }

  Future<void> deleteNote(String documentId) async {
    await _firestore.collection('notes').doc(documentId).delete();
  }

  //=========================
// PLANNER
//=========================

  Future<void> addTask({
    required String title,
    required String description,
    required String subject,
    required String priority,
    required DateTime dueDate,
  }) async {

    await _firestore.collection("planner").add({

      "userId": _auth.currentUser!.uid,

      "title": title,

      "description": description,

      "subject": subject,

      "priority": priority,

      "dueDate": dueDate.toIso8601String(),

      "isCompleted": false,

      "createdAt": FieldValue.serverTimestamp(),

    });

  }

  Stream<QuerySnapshot> getTasks() {
    return _firestore
        .collection("planner")
        .where("userId", isEqualTo: _auth.currentUser!.uid)
        .snapshots();
  }

  Future<void> deleteTask(String id) async {

    await _firestore.collection("planner").doc(id).delete();

  }

  Future<void> toggleTask(
      String id,
      bool value,
      ) async {

    await _firestore

        .collection("planner")

        .doc(id)

        .update({

      "isCompleted": value,

    });

  }

  Future<void> updateTask({
    required String id,
    required String title,
    required String description,
    required String subject,
    required String priority,
    required DateTime dueDate,
  }) async {

    await _firestore.collection("planner").doc(id).update({

      "title": title,

      "description": description,

      "subject": subject,

      "priority": priority,

      "dueDate": dueDate.toIso8601String(),

    });

  }
  Stream<int> getSubjectCount() {
    return _firestore
        .collection("subjects")
        .where(
      "userId",
      isEqualTo: _auth.currentUser!.uid,
    )
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
  Stream<int> getNoteCount() {
    return _firestore
        .collection("notes")
        .where(
      "userId",
      isEqualTo: _auth.currentUser!.uid,
    )
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
  Stream<int> getTaskCount() {
    return _firestore
        .collection("planner")
        .where(
      "userId",
      isEqualTo: _auth.currentUser!.uid,
    )
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
  Stream<int> getCompletedTaskCount() {
    return _firestore
        .collection("planner")
        .where(
      "userId",
      isEqualTo: _auth.currentUser!.uid,
    )
        .where(
      "isCompleted",
      isEqualTo: true,
    )
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }



  Stream<int> getStreak() {
    return _firestore
        .collection("users")
        .doc(_auth.currentUser!.uid)
        .snapshots()
        .map((doc) {
      if (!doc.exists) return 0;

      final data = doc.data();

      return (data?["streak"] ?? 0) as int;
    });
  }

  Future<void> increaseAIUsage() async {
    final uid = _auth.currentUser!.uid;

    await _firestore
        .collection("users")
        .doc(uid)
        .set({
      "aiUses": FieldValue.increment(1),
    }, SetOptions(merge: true));
  }
  Stream<int> getAIUsageCount() {
    final uid = _auth.currentUser!.uid;

    return _firestore
        .collection("users")
        .doc(uid)
        .snapshots()
        .map((doc) {
      if (!doc.exists) return 0;

      final data = doc.data();

      return (data?["aiUses"] ?? 0) as int;
    });
  }

  Future<void> createUserProfile({
    required String name,
    required String email,
  }) async {
    await _firestore
        .collection("users")
        .doc(_auth.currentUser!.uid)
        .set({
      "name": name,
      "email": email,
      "aiUses": 0,
      "streak": 0,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

}