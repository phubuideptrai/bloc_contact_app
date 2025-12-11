import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String email;
  final String name;

  const User({
    required this.email,
    required this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'] as String,
      name: json['name'] as String,
    );
  }

  @override
  List<Object> get props => [email, name];
}
