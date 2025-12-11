import 'package:equatable/equatable.dart';

class Contact extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? avatar;

  const Contact({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatar,
  });

  @override
  List<Object?> get props => [id, name, email, phone, avatar];
}
