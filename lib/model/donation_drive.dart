class DonationDrive {
  final String organization;
  final String name;
  final List<String> donationsId;
  final List<String> photos;
  final String? id;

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
      donationDrive['donationsId'],
      donationDrive['photos'],
      donationDrive['id']
    );
  }
}