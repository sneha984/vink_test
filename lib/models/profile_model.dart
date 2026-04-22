class ProfileModel {
  final String name;
  final String email;
  final String? profilePic;

  ProfileModel({required this.name, required this.email, this.profilePic});

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final user = json['data'] ?? {};
    final customer = json['customer_data'] ?? {};

    return ProfileModel(
      name: "${user['first_name'] ?? ''} ${user['last_name'] ?? ''}".trim(),
      email: user['email'] ?? '',
      profilePic: customer['photo'],
    );
  }
}
