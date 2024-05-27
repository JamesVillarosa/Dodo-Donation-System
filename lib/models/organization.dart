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
