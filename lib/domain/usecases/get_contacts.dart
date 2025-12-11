import 'package:dartz/dartz.dart';
import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class GetContacts {
  final ContactRepository repository;

  GetContacts(this.repository);

  Future<Either<Exception, List<Contact>>> call({int page = 1, int limit = 10}) async {
    return await repository.getContacts(page: page, limit: limit);
  }
}
