import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/contact.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  static const int _pageSize = 10;
  int _currentPage = 0;

  ContactsBloc() : super(ContactsInitial()) {
    on<LoadContacts>(_onLoadContacts);
    on<SearchContacts>(_onSearchContacts);
    on<LoadMoreContacts>(_onLoadMoreContacts);
  }

  // Mock data - expanded for pagination testing
  List<Contact> get _mockContacts => List.generate(
    50,
    (index) => Contact(
      id: '${index + 1}',
      name: 'Contact ${index + 1}',
      email: 'contact${index + 1}@example.com',
      phone: '+1 234 567 ${(8900 + index).toString().padLeft(4, '0')}',
    ),
  );

  Future<void> _onLoadContacts(
    LoadContacts event,
    Emitter<ContactsState> emit,
  ) async {
    emit(ContactsLoading());
    _currentPage = 0;

    await Future.delayed(const Duration(seconds: 1)); // Simulate API call

    final allContacts = _mockContacts;
    final initialContacts = allContacts.take(_pageSize).toList();

    emit(ContactsLoaded(
      contacts: initialContacts,
      filteredContacts: initialContacts,
      hasMore: initialContacts.length < allContacts.length,
    ));
  }

  Future<void> _onSearchContacts(
    SearchContacts event,
    Emitter<ContactsState> emit,
  ) async {
    if (state is ContactsLoaded) {
      final currentState = state as ContactsLoaded;

      if (event.query.isEmpty) {
        emit(currentState.copyWith(
          filteredContacts: currentState.contacts,
        ));
      } else {
        final filtered = currentState.contacts.where((contact) {
          final query = event.query.toLowerCase();
          return contact.name.toLowerCase().contains(query) ||
                 contact.email.toLowerCase().contains(query) ||
                 contact.phone.toLowerCase().contains(query);
        }).toList();

        emit(currentState.copyWith(
          filteredContacts: filtered,
        ));
      }
    }
  }

  Future<void> _onLoadMoreContacts(
    LoadMoreContacts event,
    Emitter<ContactsState> emit,
  ) async {
    if (state is ContactsLoaded) {
      final currentState = state as ContactsLoaded;

      // Don't load more if already loading or no more data
      if (currentState.isLoadingMore || !currentState.hasMore) {
        return;
      }

      emit(currentState.copyWith(isLoadingMore: true));

      await Future.delayed(const Duration(seconds: 1)); // Simulate API call

      _currentPage++;
      final allContacts = _mockContacts;
      final startIndex = _currentPage * _pageSize;
      final endIndex = startIndex + _pageSize;

      if (startIndex >= allContacts.length) {
        emit(currentState.copyWith(
          isLoadingMore: false,
          hasMore: false,
        ));
        return;
      }

      final newContacts = allContacts.skip(startIndex).take(_pageSize).toList();
      final updatedContacts = [...currentState.contacts, ...newContacts];

      emit(ContactsLoaded(
        contacts: updatedContacts,
        filteredContacts: updatedContacts,
        hasMore: endIndex < allContacts.length,
        isLoadingMore: false,
      ));
    }
  }
}
