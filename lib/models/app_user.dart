enum UserRole { user, admin }

class AppUser {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String? profileImage;
  final UserRole role;

  const AppUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.profileImage,
    this.role = UserRole.user,
  });

  String get fullName => '$firstName $lastName';
}
