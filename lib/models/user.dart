class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String? displayName;
  final String? bio;
  final String? profilePicture;
  final bool isVerified;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.displayName,
    this.bio,
    this.profilePicture,
    required this.isVerified,
  });

  // Convert JSON to User object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      displayName: json['display_name'],
      bio: json['bio'],
      profilePicture: json['profile_picture'],
      isVerified: json['is_verified'] ?? false,
    );
  }
}
