class Organization {
  final String name;
  final String email;
  final String contact;
  final String address;
  final List<String> proofImages;
  final List<Initiative> initiatives;

  Organization({
    required this.name,
    required this.email,
    required this.contact,
    required this.address,
    required this.proofImages,
    required this.initiatives,
  });
}

class Initiative {
  final String name;
  final DateTime createdDate;
  final String organizer;
  final String description;

  Initiative({
    required this.name,
    required this.createdDate,
    required this.organizer,
    required this.description,
  });
}

class Donor {
  final String name;
  final String email;
  final String contactNumber;
  final String address;
  final List<Donation> donations;

  Donor({
    required this.name,
    required this.email,
    required this.contactNumber,
    required this.address,
    required this.donations,
  });
}

class Donation {
  final double amount;
  final DateTime date;
  final DonationType type;
  final List<Item>? items;

  Donation({
    required this.amount,
    required this.date,
    required this.type,
    this.items,
  });
}

class Item {
  final String name;
  final int quantity;

  Item({
    required this.name,
    required this.quantity,
  });
}

enum DonationType {
  monetary,
  inKind,
}
