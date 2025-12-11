import 'package:equatable/equatable.dart';

abstract class ContactsEvent extends Equatable {
  const ContactsEvent();

  @override
  List<Object> get props => [];
}

class LoadContacts extends ContactsEvent {}

class SearchContacts extends ContactsEvent {
  final String query;

  const SearchContacts({required this.query});

  @override
  List<Object> get props => [query];
}

class LoadMoreContacts extends ContactsEvent {}
