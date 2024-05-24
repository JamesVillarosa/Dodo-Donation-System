class Organization {
  final String owner;
  final String name;
  final String proofOfLegitimacy;
  final bool isApproved;
  final List<String> donationDrives;
  final String about;
  final bool isOpen;
  final String? id;

  Organization(
    this.owner,
    this.name,
    this.proofOfLegitimacy,
    this.isApproved,
    this.donationDrives,
    this.about,
    this.isOpen,
    [this.id]
  );

  //exclude id since we dont store it in the actual document
  Map<String, dynamic> toMap() {
    return {
      'owner': owner,
      'name': name,
      'proofOfLegitimacy': proofOfLegitimacy,
      'isApproved': isApproved,
      'donationDrives': donationDrives,
      'about': about,
      'isOpen': isOpen
    };
  }

  static Organization fromMap(Map<String, dynamic> organization) {
    return Organization(
      organization['owner'],
      organization['name'],
      organization['proofOfLegitimacy'],
      organization['isApproved'],
      organization['donationDrives'],
      organization['about'],
      organization['isOpen'],
      organization['id']
    );
  }
}