import 'dart:convert';

class Donation {
  String? id;
  String userEmail;
  String orgName;
  List<String> category;
  String mode;
  num weight;
  String photo;
  DateTime date;
  String status;
  List<String> pickUp;

  Donation({
    this.id,
    required this.userEmail,
    required this.orgName,
    required this.category,
    required this.mode,
    required this.weight,
    required this.photo,
    required this.date,
    required this.status,
    required this.pickUp,
  });

  factory Donation.fromJson(Map<String, dynamic> json) {
    return Donation(
      id: json['id'],
      userEmail: json['userEmail'],
      orgName: json['orgName'],
      category: List<String>.from(json['category']),
      mode: json['mode'],
      weight: json['weight'],
      photo: json['photo'],
      date: DateTime.parse(json['date']),
      status: json['status'],
      pickUp: List<String>.from(json['pickUp'])
    );
  }

  static List<Donation> fromJsonArray(String jsonData) {
    final Iterable<dynamic> data = jsonDecode(jsonData);
    return data.map<Donation>((dynamic d) => Donation.fromJson(d)).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'userEmail': userEmail,
      'orgName': orgName,
      'category': category,
      'mode': mode,
      'weight': weight,
      'photo': photo,
      'date': date.toIso8601String(),
      'status': status,
      'pickUp': pickUp
    };
  }
}