class UserModel {
  String name;
  String username;
  String? profileImage;

  UserModel({
    required this.name,
    required this.username,
    this.profileImage,
  });
}
