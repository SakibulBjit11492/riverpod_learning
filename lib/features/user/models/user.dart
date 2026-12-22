class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String city;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      city: json['address']['city'] as String, // nested
    );
  }
}
