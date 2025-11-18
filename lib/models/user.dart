import 'package:eco_route_planner/models/transport_mode.dart';

class User {
  final String id;
  final String fullName;
  final String username;
  final String email;
  final String city;
  final TransportMode preferredMode;

  User({
    required this.id,
    required this.fullName,
    required this.username,
    required this.email,
    required this.city,
    required this.preferredMode,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'username': username,
      'email': email,
      'city': city,
      'preferredMode': preferredMode.index,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fullName: json['fullName'],
      username: json['username'],
      email: json['email'],
      city: json['city'],
      preferredMode: TransportMode.values[json['preferredMode']],
    );
  }
}
