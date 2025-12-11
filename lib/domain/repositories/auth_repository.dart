import 'package:dartz/dartz.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Exception, User>> login(String email, String password);
  Future<Either<Exception, User>> register(String name, String email, String password);
  Future<Either<Exception, void>> logout();
  Future<Either<Exception, User>> getCurrentUser();
}
