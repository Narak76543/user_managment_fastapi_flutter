class User {
  final int? id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String job;
  final String? imageUrl;

  User({
    this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    required this.job,
    this.imageUrl,
  });

  // Convert JSON to User object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      job: json['job'],
      imageUrl: json['image_url'],
    );
  }

  // Convert User object to JSON (for sending to API)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'job': job,
      'image_url': imageUrl,
    };
  }
}