import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserAPI {
  static final FirebaseFirestore db = FirebaseFirestore.instance;
  
  Future<String> addUser(Map<String, dynamic> user) async {
    try {
      await db.collection("users").doc(user['id']).set(user);
      return "Successfully added user!";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}: ${e.message}'";
    }
  }

  Stream<QuerySnapshot> getAllUsers() {
    return db.collection("users").snapshots();
  }

  Future<String> deleteUser(String id) async {
    try {
      await db.collection("users").doc(id).delete();
      return "Successfully deleted user!";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}: ${e.message}'";
    }
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> fetchUserInfo(String email) {
    return db.collection('users').where('userEmail', isEqualTo: email).limit(1).get().then((querySnapshot) {
      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first;
      } else {
        throw Exception('User not found');
      }
    });
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> fetchUserById(String id) {
    return db.collection('users').doc(id).get();
  }
}