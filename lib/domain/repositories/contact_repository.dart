import 'package:dartz/dartz.dart';
import '../entities/contact.dart';

abstract class ContactRepository {
  Future<Either<Exception, List<Contact>>> getContacts({int page = 1, int limit = 10});
  Future<Either<Exception, Contact>> getContactById(String id);
  Future<Either<Exception, Contact>> createContact(Contact contact);
  Future<Either<Exception, Contact>> updateContact(Contact contact);
  Future<Either<Exception, void>> deleteContact(String id);
}
