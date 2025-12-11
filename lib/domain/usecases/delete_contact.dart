import 'package:dartz/dartz.dart';
import '../repositories/contact_repository.dart';

class DeleteContact {
  final ContactRepository repository;

  DeleteContact(this.repository);

  Future<Either<Exception, void>> call(String id) async {
    return await repository.deleteContact(id);
  }
}
