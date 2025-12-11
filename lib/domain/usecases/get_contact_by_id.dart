import 'package:dartz/dartz.dart';
import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class GetContactById {
  final ContactRepository repository;

  GetContactById(this.repository);

  Future<Either<Exception, Contact>> call(String id) async {
    return await repository.getContactById(id);
  }
}
