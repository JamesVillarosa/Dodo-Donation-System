import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class StorageApi {
  final storageRef = FirebaseStorage.instance.ref();

  Future<String?> addOrganizationProof(File file) async {
    final proofRef = storageRef.child('organizations/${file.uri.pathSegments.last}');

    try {
      await proofRef.putFile(file);
      final downloadURL = await proofRef.getDownloadURL();
      return downloadURL;
    } on FirebaseException {
      return null;
    }
  }

  Future<String?> addDonationImage(File file) async {
    final proofRef = storageRef.child('donations/${file.uri.pathSegments.last}');

    try {
      await proofRef.putFile(file);
      final downloadURL = await proofRef.getDownloadURL();
      return downloadURL;
    } on FirebaseException {
      return null;
    }
  }

  Future<String?> addDonationDriveImage(File file) async {
    final imageRef = storageRef.child('donationDrives/${file.uri.pathSegments.last}');
    
    try {
      await imageRef.putFile(file);
      final downloadUrl = await imageRef.getDownloadURL();
      return downloadUrl;
    } on FirebaseException {
      return null;
    }
  }
}