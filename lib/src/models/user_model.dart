class UserProfile {
  int id;
  String surname;
  String name;
  String profileImage;
  String role;
  String email;
  String phonenumber;
  UserProfile({
    required this.email,
    required this.phonenumber,
    required this.id,
    required this.role,
    required this.name,
    required this.profileImage,
    required this.surname,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      phonenumber: json['phonenumber'] ?? '',
      email: json['email'] ?? '',
      profileImage: json['profile_image'] ??
          'https://upload.wikimedia.org/wikipedia/en/3/3c/User_default_picture.jpg',
      surname: json['surname'] ?? '',
      role: json['role'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'surname': surname,
      'name': name,
      'profile_image': profileImage,
      'role': role,
      'email': email,
      'phonenumber': phonenumber,
    };
  }

  static fromMap(Map<String, dynamic> userProfile) {}
}
