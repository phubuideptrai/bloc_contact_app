import 'package:dartz/dartz.dart';
import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class CreateContact {
  final ContactRepository repository;

  CreateContact(this.repository);

  Future<Either<Exception, Contact>> call(Contact contact) async {
    return await repository.createContact(contact);
  }
}
