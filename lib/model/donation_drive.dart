class DonationDrive {
  String organization;
  String name;
  List<String> donationsId;
  List<String> photos;
  String? id;

  DonationDrive(
    this.organization,
    this.name,
    this.donationsId,
    this.photos,
    [this.id]
  );

  //exclude id since we dont store it in the actual document
  Map<String, dynamic> toMap() {
    return {
      'organization': organization,
      'name': name,
      'donationsId': donationsId,
      'photos': photos,
    };
  }

  static DonationDrive fromMap(Map<String, dynamic> donationDrive) {
    return DonationDrive(
      donationDrive['organization'],
      donationDrive['name'],
      List.from(donationDrive['donationsId']),
      List.from(donationDrive['photos']),
      donationDrive['id']
    );
  }
}