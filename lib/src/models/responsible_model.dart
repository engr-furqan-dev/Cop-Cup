class ResponsibleModel {
  final int id;
  final int? userid;
  final String compnayName;
  final String businessType;
  final String phoneNo;
  final String address;
  final String KbisNumber;
  final String? createdAt;
  final String? updatedAt;

  ResponsibleModel({
    required this.id,
    this.userid,
    required this.compnayName,
    required this.businessType,
    required this.phoneNo,
    required this.address,
    required this.KbisNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory ResponsibleModel.fromJson(Map<String, dynamic> json) {
    return ResponsibleModel(
      id: json['id'] ?? 0,
      userid: json['userid'],
      compnayName: json['compnayName'] ?? '',
      businessType: json['businessType'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      address: json['address'] ?? '',
      KbisNumber: json['KbisNumber'] ?? '',
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userid': userid,
      'compnayName': compnayName,
      'businessType': businessType,
      'phoneNo': phoneNo,
      'address': address,
      'KbisNumber': KbisNumber,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  static ResponsibleModel fromMap(Map<String, dynamic> userProfile) {
    return ResponsibleModel(
      id: userProfile['id'] ?? 0,
      userid: userProfile['userid'],
      compnayName: userProfile['compnayName'] ?? '',
      businessType: userProfile['businessType'] ?? '',
      phoneNo: userProfile['phoneNo'] ?? '',
      address: userProfile['address'] ?? '',
      KbisNumber: userProfile['KbisNumber'] ?? '',
      createdAt: userProfile['createdAt'],
      updatedAt: userProfile['updatedAt'],
    );
  }
}
