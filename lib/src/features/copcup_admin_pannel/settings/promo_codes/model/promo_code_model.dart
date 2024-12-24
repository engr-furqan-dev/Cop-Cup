class PromoCodeModel {
  final int? id;
  final String? codeName;
  final int? maxLimit;
  final String? category;
  final String?
      expiry; // Storing as a String; consider DateTime for handling dates.
  final String? createdAt;
  final String? updatedAt;

  PromoCodeModel({
    this.id,
    this.codeName,
    this.maxLimit,
    this.category,
    this.expiry,
    this.createdAt,
    this.updatedAt,
  });

  // Factory constructor for creating a PromoCodeModel from a JSON map
  factory PromoCodeModel.fromJson(Map<String, dynamic> json) {
    return PromoCodeModel(
      id: json['id'] as int?,
      codeName: json['code_name'] as String?,
      maxLimit: json['max_limit'] as int?,
      category: json['category'] as String?,
      expiry: json['expiry'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  // Method to convert a PromoCodeModel instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code_name': codeName,
      'max_limit': maxLimit,
      'category': category,
      'expiry': expiry,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
