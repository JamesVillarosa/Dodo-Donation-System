import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserAPI {
  static final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<String> addUser(Map<String, dynamic> user) async {
    try {
      await db.collection("users").add(user);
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

  Future<String> editUser(String? id, String firstName, String lastName, List<String> address, String contactNumber, String city, String province, String zipCode, String userEmail) async {
    try {
      await db.collection("users").doc(id!).update({
        'firstName': firstName,
        'lastName': lastName,
        'address': address,
        'contactNumber': contactNumber,
        'city': city,
        'province': province,
        'zipCode': zipCode,
        'userEmail': userEmail,
      });
      return "Successfully edited user!";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}: ${e.message}'";
    }
  }
}