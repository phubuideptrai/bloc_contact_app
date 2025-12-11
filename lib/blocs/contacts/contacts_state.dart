import 'package:equatable/equatable.dart';
import '../../models/contact.dart';

abstract class ContactsState extends Equatable {
  const ContactsState();

  @override
  List<Object> get props => [];
}

class ContactsInitial extends ContactsState {}

class ContactsLoading extends ContactsState {}

class ContactsLoaded extends ContactsState {
  final List<Contact> contacts;
  final List<Contact> filteredContacts;
  final bool hasMore;
  final bool isLoadingMore;

  const ContactsLoaded({
    required this.contacts,
    required this.filteredContacts,
    this.hasMore = true,
    this.isLoadingMore = false,
  });

  ContactsLoaded copyWith({
    List<Contact>? contacts,
    List<Contact>? filteredContacts,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return ContactsLoaded(
      contacts: contacts ?? this.contacts,
      filteredContacts: filteredContacts ?? this.filteredContacts,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object> get props => [contacts, filteredContacts, hasMore, isLoadingMore];
}

class ContactsError extends ContactsState {
  final String message;

  const ContactsError({required this.message});

  @override
  List<Object> get props => [message];
}
