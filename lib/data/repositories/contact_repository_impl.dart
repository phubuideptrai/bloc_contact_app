import 'package:dartz/dartz.dart';
import '../../domain/entities/contact.dart';
import '../../domain/repositories/contact_repository.dart';
import '../datasources/contact_remote_datasource.dart';
import '../models/contact_model.dart';

class ContactRepositoryImpl implements ContactRepository {
  final ContactRemoteDataSource remoteDataSource;

  ContactRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Exception, List<Contact>>> getContacts({int page = 1, int limit = 10}) async {
    try {
      final contacts = await remoteDataSource.getContacts(page: page, limit: limit);
      return Right(contacts);
    } on Exception catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<Exception, Contact>> getContactById(String id) async {
    try {
      final contact = await remoteDataSource.getContactById(id);
      return Right(contact);
    } on Exception catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<Exception, Contact>> createContact(Contact contact) async {
    try {
      final contactModel = ContactModel.fromEntity(contact);
      final createdContact = await remoteDataSource.createContact(contactModel);
      return Right(createdContact);
    } on Exception catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<Exception, Contact>> updateContact(Contact contact) async {
    try {
      final contactModel = ContactModel.fromEntity(contact);
      final updatedContact = await remoteDataSource.updateContact(contactModel);
      return Right(updatedContact);
    } on Exception catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<Exception, void>> deleteContact(String id) async {
    try {
      await remoteDataSource.deleteContact(id);
      return const Right(null);
    } on Exception catch (e) {
      return Left(e);
    }
  }
}
