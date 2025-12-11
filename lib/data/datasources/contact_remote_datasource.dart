import 'package:dio/dio.dart';
import '../models/contact_model.dart';

abstract class ContactRemoteDataSource {
  Future<List<ContactModel>> getContacts({int page = 1, int limit = 10});
  Future<ContactModel> getContactById(String id);
  Future<ContactModel> createContact(ContactModel contact);
  Future<ContactModel> updateContact(ContactModel contact);
  Future<void> deleteContact(String id);
}

class ContactRemoteDataSourceImpl implements ContactRemoteDataSource {
  final Dio dio;

  // Mock data storage - Generate 50 contacts for pagination demo
  static final List<ContactModel> _mockContacts = List.generate(
    50,
    (index) => ContactModel(
      id: '${index + 1}',
      name: 'Contact ${index + 1}',
      email: 'contact${index + 1}@example.com',
      phone: '+1${(1000000000 + index).toString()}',
      avatarUrl: 'https://i.pravatar.cc/150?img=${(index % 70) + 1}',
    ),
  );

  ContactRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ContactModel>> getContacts({int page = 1, int limit = 10}) async {
    // Mock API call with pagination - no backend
    await Future.delayed(const Duration(milliseconds: 800));

    final startIndex = (page - 1) * limit;
    final endIndex = startIndex + limit;

    if (startIndex >= _mockContacts.length) {
      return [];
    }

    final actualEndIndex = endIndex > _mockContacts.length
        ? _mockContacts.length
        : endIndex;

    return _mockContacts.sublist(startIndex, actualEndIndex);
  }

  @override
  Future<ContactModel> getContactById(String id) async {
    // Mock API call - no backend
    await Future.delayed(const Duration(milliseconds: 500));
    final contact = _mockContacts.firstWhere(
      (c) => c.id == id,
      orElse: () => throw Exception('Contact not found'),
    );
    return contact;
  }

  @override
  Future<ContactModel> createContact(ContactModel contact) async {
    // Mock API call - no backend
    await Future.delayed(const Duration(milliseconds: 600));
    final newContact = ContactModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: contact.name,
      email: contact.email,
      phone: contact.phone,
      avatarUrl: contact.avatarUrl,
    );
    _mockContacts.add(newContact);
    return newContact;
  }

  @override
  Future<ContactModel> updateContact(ContactModel contact) async {
    // Mock API call - no backend
    await Future.delayed(const Duration(milliseconds: 600));
    final index = _mockContacts.indexWhere((c) => c.id == contact.id);
    if (index != -1) {
      _mockContacts[index] = contact;
      return contact;
    }
    throw Exception('Contact not found');
  }

  @override
  Future<void> deleteContact(String id) async {
    // Mock API call - no backend
    await Future.delayed(const Duration(milliseconds: 500));
    _mockContacts.removeWhere((c) => c.id == id);
  }
}
