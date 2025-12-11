import 'package:dartz/dartz.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class Register {
  final AuthRepository repository;

  Register(this.repository);

  Future<Either<Exception, User>> call(String name, String email, String password) async {
    return await repository.register(name, email, password);
  }
}
