class DonationDrive {
  String organization;
  String name;
  String description;
  List<String> donationsId;
  List<String> photos;
  bool isOpen;
  String? id;

  DonationDrive(
    this.organization,
    this.name,
    this.description,
    this.donationsId,
    this.photos,
    this.isOpen,
    [this.id]
  );

  //exclude id since we dont store it in the actual document
  Map<String, dynamic> toMap() {
    return {
      'organization': organization,
      'name': name,
      'description': description,
      'donationsId': donationsId,
      'photos': photos,
      'isOpen': isOpen
    };
  }

  static DonationDrive fromMap(Map<String, dynamic> donationDrive) {
    return DonationDrive(
      donationDrive['organization'],
      donationDrive['name'],
      donationDrive['description'],
      List.from(donationDrive['donationsId']),
      List.from(donationDrive['photos']),
      donationDrive['isOpen'],
      donationDrive['id']
    );
  }
}