import 'package:equatable/equatable.dart';
import '../../domain/entities/contact.dart';

abstract class ContactState extends Equatable {
  const ContactState();

  @override
  List<Object?> get props => [];
}

class ContactInitial extends ContactState {}

class ContactLoading extends ContactState {}

class ContactsLoaded extends ContactState {
  final List<Contact> contacts;
  final bool hasReachedMax;
  final int currentPage;

  const ContactsLoaded({
    required this.contacts,
    this.hasReachedMax = false,
    this.currentPage = 1,
  });

  ContactsLoaded copyWith({
    List<Contact>? contacts,
    bool? hasReachedMax,
    int? currentPage,
  }) {
    return ContactsLoaded(
      contacts: contacts ?? this.contacts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [contacts, hasReachedMax, currentPage];
}

class ContactsLoadingMore extends ContactState {
  final List<Contact> contacts;

  const ContactsLoadingMore(this.contacts);

  @override
  List<Object?> get props => [contacts];
}

class ContactLoaded extends ContactState {
  final Contact contact;

  const ContactLoaded(this.contact);

  @override
  List<Object?> get props => [contact];
}

class ContactCreated extends ContactState {
  final Contact contact;

  const ContactCreated(this.contact);

  @override
  List<Object?> get props => [contact];
}

class ContactUpdated extends ContactState {
  final Contact contact;

  const ContactUpdated(this.contact);

  @override
  List<Object?> get props => [contact];
}

class ContactDeleted extends ContactState {}

class ContactError extends ContactState {
  final String message;

  const ContactError(this.message);

  @override
  List<Object?> get props => [message];
}
