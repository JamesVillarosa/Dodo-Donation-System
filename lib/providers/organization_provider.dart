import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/api/organization_api.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:flutter/material.dart';

class OrganizationProvider with ChangeNotifier {
  late OrganizationApi organizationApi;
  late Stream<QuerySnapshot> _organizationStream;

  OrganizationProvider() {
    organizationApi = OrganizationApi();
    fetchOrganizations();
  }

  Stream<QuerySnapshot> get organizations => _organizationStream;

  Future<QuerySnapshot<Map<String, dynamic>>> fetchOrganizationByOwnerId(String id) {
    return organizationApi.fetchOrganizationByOwnerId(id);
  }

  void fetchOrganizations() {
    _organizationStream = organizationApi.fetchOrganizations();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchPendingOrganizations() {
    return organizationApi.fetchPendingOrganizations();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> fetchApprovedOrganizations() {
    return organizationApi.fetchApprovedOrganizations();
  }

  Future<bool> addOrganization(Organization organization) async {
    bool result = await organizationApi.addOrganization(organization);
    notifyListeners();
    return result;
  }

  Future<bool> editOrganization(Organization organization) async {
    bool result = await organizationApi.editOrganization(organization);
    notifyListeners();
    return result;
  }

  Future<bool> deleteOrganization(Organization organization) async {
    bool result = await organizationApi.deleteOrganization(organization);
    notifyListeners();
    return result;
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> fetchOrganizationByOrgId(String id) async {
    DocumentSnapshot<Map<String, dynamic>> result = await organizationApi.fetchOrganizationByOrgId(id);
    return result;
  }
}