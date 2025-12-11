import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_contacts.dart';
import '../../domain/usecases/get_contact_by_id.dart';
import '../../domain/usecases/create_contact.dart';
import '../../domain/usecases/update_contact.dart';
import '../../domain/usecases/delete_contact.dart';
import 'contact_event.dart';
import 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final GetContacts getContacts;
  final GetContactById getContactById;
  final CreateContact createContact;
  final UpdateContact updateContact;
  final DeleteContact deleteContact;

  ContactBloc({
    required this.getContacts,
    required this.getContactById,
    required this.createContact,
    required this.updateContact,
    required this.deleteContact,
  }) : super(ContactInitial()) {
    on<LoadContactsEvent>(_onLoadContacts);
    on<LoadMoreContactsEvent>(_onLoadMoreContacts);
    on<LoadContactByIdEvent>(_onLoadContactById);
    on<CreateContactEvent>(_onCreateContact);
    on<UpdateContactEvent>(_onUpdateContact);
    on<DeleteContactEvent>(_onDeleteContact);
  }

  Future<void> _onLoadContacts(
    LoadContactsEvent event,
    Emitter<ContactState> emit,
  ) async {
    if (event.isRefresh && state is ContactsLoaded) {
      final currentState = state as ContactsLoaded;
      emit(ContactsLoadingMore(currentState.contacts));
    } else {
      emit(ContactLoading());
    }

    final result = await getContacts(page: 1, limit: 10);
    result.fold(
      (error) => emit(ContactError(error.toString())),
      (contacts) => emit(ContactsLoaded(
        contacts: contacts,
        hasReachedMax: contacts.length < 10,
        currentPage: 1,
      )),
    );
  }

  Future<void> _onLoadMoreContacts(
    LoadMoreContactsEvent event,
    Emitter<ContactState> emit,
  ) async {
    final currentState = state;
    if (currentState is! ContactsLoaded || currentState.hasReachedMax) {
      return;
    }

    emit(ContactsLoadingMore(currentState.contacts));

    final nextPage = currentState.currentPage + 1;
    final result = await getContacts(page: nextPage, limit: 10);

    result.fold(
      (error) => emit(currentState.copyWith()),
      (newContacts) {
        if (newContacts.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(ContactsLoaded(
            contacts: [...currentState.contacts, ...newContacts],
            hasReachedMax: newContacts.length < 10,
            currentPage: nextPage,
          ));
        }
      },
    );
  }

  Future<void> _onLoadContactById(
    LoadContactByIdEvent event,
    Emitter<ContactState> emit,
  ) async {
    emit(ContactLoading());
    final result = await getContactById(event.id);
    result.fold(
      (error) => emit(ContactError(error.toString())),
      (contact) => emit(ContactLoaded(contact)),
    );
  }

  Future<void> _onCreateContact(
    CreateContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    emit(ContactLoading());
    final result = await createContact(event.contact);
    result.fold(
      (error) => emit(ContactError(error.toString())),
      (contact) => emit(ContactCreated(contact)),
    );
  }

  Future<void> _onUpdateContact(
    UpdateContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    emit(ContactLoading());
    final result = await updateContact(event.contact);
    result.fold(
      (error) => emit(ContactError(error.toString())),
      (contact) => emit(ContactUpdated(contact)),
    );
  }

  Future<void> _onDeleteContact(
    DeleteContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    emit(ContactLoading());
    final result = await deleteContact(event.id);
    result.fold(
      (error) => emit(ContactError(error.toString())),
      (_) => emit(ContactDeleted()),
    );
  }
}
