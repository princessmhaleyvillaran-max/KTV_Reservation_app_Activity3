// User Model to store user information
// Guideline 10: This model supports saving data into a local list
// Role-based: Customer or Admin

class UserModel {
  final String username;
  final String email;
  final String password;
  final String firstName;
  final String middleName;
  final String surname;
  final String role; // Customer or Admin
  final String profilePictureUrl;

  UserModel({
    required this.username,
    required this.email,
    required this.password,
    required this.firstName,
    required this.middleName,
    required this.surname,
    required this.role,
    required this.profilePictureUrl,
  });

  // Get full name
  String get fullName {
    if (middleName.isEmpty) {
      return '$firstName $surname';
    }
    return '$firstName $middleName $surname';
  }

  // Get initials for avatar fallback
  String get initials {
    String first = firstName.isNotEmpty ? firstName[0] : '';
    String last = surname.isNotEmpty ? surname[0] : '';
    return '$first$last'.toUpperCase();
  }
}
