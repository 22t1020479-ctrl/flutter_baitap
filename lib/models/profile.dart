class Profile {
  final String name;
  final String email;
  final String role;

  Profile({required this.name, required this.email, required this.role});

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      name: json['name'],
      email: json['email'],
      role: json['role'],
    );
  }
}
