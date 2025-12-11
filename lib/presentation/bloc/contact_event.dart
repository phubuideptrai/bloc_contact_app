import 'package:equatable/equatable.dart';
import '../../domain/entities/contact.dart';

abstract class ContactEvent extends Equatable {
  const ContactEvent();

  @override
  List<Object?> get props => [];
}

class LoadContactsEvent extends ContactEvent {
  final bool isRefresh;

  const LoadContactsEvent({this.isRefresh = false});

  @override
  List<Object?> get props => [isRefresh];
}

class LoadMoreContactsEvent extends ContactEvent {}

class LoadContactByIdEvent extends ContactEvent {
  final String id;

  const LoadContactByIdEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class CreateContactEvent extends ContactEvent {
  final Contact contact;

  const CreateContactEvent(this.contact);

  @override
  List<Object?> get props => [contact];
}

class UpdateContactEvent extends ContactEvent {
  final Contact contact;

  const UpdateContactEvent(this.contact);

  @override
  List<Object?> get props => [contact];
}

class DeleteContactEvent extends ContactEvent {
  final String id;

  const DeleteContactEvent(this.id);

  @override
  List<Object?> get props => [id];
}
