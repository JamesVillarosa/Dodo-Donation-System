class Organization {
  String owner;
  String name;
  String proofOfLegitimacy;
  bool isApproved;
  List<String> donationDrives;
  String about;
  bool isOpen;
  String? id;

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
      List<String>.from(organization['donationDrives']),
      organization['about'],
      organization['isOpen'],
      organization['id']
    );
  }
}