import 'dart:convert';

class AppUser {
  String? id;
  String firstName;
  String lastName;
  List<String> address;
  String contactNumber;
  String city;
  String province;
  String zipCode;
  String userEmail;

  AppUser({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.contactNumber,
    required this.city,
    required this.province,
    required this.zipCode,
    required this.userEmail,
  });

  // Factory constructor to instantiate object from JSON format
  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      address: List<String>.from(json['address']),
      contactNumber: json['contactNumber'],
      city: json['city'],
      province: json['province'],
      zipCode: json['zipCode'],
      userEmail: json['userEmail'],
    );
  }

  static List<AppUser> fromJsonArray(String jsonData) {
    final Iterable<dynamic> data = jsonDecode(jsonData);
    return data.map<AppUser>((dynamic d) => AppUser.fromJson(d)).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'address': address,
      'contactNumber': contactNumber,
      'city': city,
      'province': province,
      'zipCode': zipCode,
      'userEmail': userEmail,
    };
  }
}