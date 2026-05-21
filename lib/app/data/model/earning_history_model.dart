class EarningHistoryModel {
  final int? id;
  final double? amount;
  final int? generationLevel;
  final String? description;
  final String? createdAt;
  final SourceUser? sourceUser;

  EarningHistoryModel({
    this.id,
    this.amount,
    this.generationLevel,
    this.description,
    this.createdAt,
    this.sourceUser,
  });

  factory EarningHistoryModel.fromJson(Map<String, dynamic> json) {
    try {
      return EarningHistoryModel(
        id: json['id'] is int
            ? json['id']
            : int.tryParse(json['id']?.toString() ?? ''),

        amount: json['amount'] != null
            ? double.tryParse(json['amount'].toString()) ?? 0.0
            : 0.0,

        generationLevel: json['generation_level'] is int
            ? json['generation_level']
            : int.tryParse(json['generation_level']?.toString() ?? ''),

        description: json['description']?.toString(),

        createdAt: json['created_at']?.toString(),

        sourceUser: json['source_user'] != null &&
            json['source_user'] is Map<String, dynamic>
            ? SourceUser.fromJson(json['source_user'])
            : null,
      );
    } catch (e) {
      print("EarningHistoryModel Parse Error: $e");

      // fallback data return করবে যাতে app crash না হয়
      return EarningHistoryModel(
        id: 0,
        amount: 0.0,
        generationLevel: 0,
        description: "",
        createdAt: "",
        sourceUser: null,
      );
    }
  }
}

class SourceUser {
  final int? id;
  final String? name;
  final String? profileImage;

  SourceUser({
    this.id,
    this.name,
    this.profileImage,
  });

  factory SourceUser.fromJson(Map<String, dynamic> json) {
    try {
      return SourceUser(
        id: json['id'] is int
            ? json['id']
            : int.tryParse(json['id']?.toString() ?? ''),

        name: json['name']?.toString() ?? "Unknown",

        profileImage: json['profile_image']?.toString() ?? "",
      );
    } catch (e) {
      print("SourceUser Parse Error: $e");

      return SourceUser(
        id: 0,
        name: "Unknown",
        profileImage: "",
      );
    }
  }
}