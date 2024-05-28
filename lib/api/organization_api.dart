import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/models/organization.dart';

class OrganizationApi {
  final db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> fetchOrganizations() {
    return db.collection('organizations').snapshots();
  }

  Future<bool> addOrganization(Organization organization) async {
    try {
      await db.collection('organizations').add(organization.toMap());
      return true;
    } on FirebaseException {
      return false;
    }
  }

  Future<bool> editOrganization(Organization organization) async {
    try {
      await db.collection('organizations').doc(organization.id).update(organization.toMap());
      return true;
    } on FirebaseException {
      return false;
    }
  }

  Future<bool> deleteOrganization(Organization organization) async {
    try {
      await db.collection('organizations').doc(organization.id).delete();
      return true;
    } on FirebaseException {
      return false;
    }
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> fetchOrganizationByOrgId(String id) {
    return db.collection('organizations').doc(id).get();
  }
}