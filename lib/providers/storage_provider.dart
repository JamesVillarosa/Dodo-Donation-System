import 'dart:io';

import 'package:cmsc_23_project/api/storage_api.dart';
import 'package:flutter/foundation.dart';

class StorageProvider with ChangeNotifier {
  late StorageApi storageApi;

  StorageProvider() {
    storageApi = StorageApi();
  }

  Future<String?> addOrganizationProof(File file) async {
    String? downloadURL = await storageApi.addOrganizationProof(file);
    notifyListeners();
    return downloadURL;
  }

  Future<String?> addDonationImage(File file) async {
    String? downloadURL = await storageApi.addDonationImage(file);
    notifyListeners();
    return downloadURL;
  }

  Future<String?> addDonationDriveImage(File file) async {
    String? downloadURL = await storageApi.addDonationDriveImage(file);
    notifyListeners();
    return downloadURL;
  }
}