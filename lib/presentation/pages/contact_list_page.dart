import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/contact_bloc.dart';
import '../bloc/contact_event.dart';
import '../bloc/contact_state.dart';

class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Setup scroll listener for lazy loading
    _scrollController.addListener(_onScroll);

    // Auto-load contacts when page opens - use addPostFrameCallback
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ContactBloc>().add(const LoadContactsEvent());
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ContactBloc>().add(LoadMoreContactsEvent());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ContactBloc>().add(const LoadContactsEvent(isRefresh: true));
            },
          ),
        ],
      ),
      body: BlocBuilder<ContactBloc, ContactState>(
        builder: (context, state) {
          if (state is ContactLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ContactsLoaded || state is ContactsLoadingMore) {
            final contacts = state is ContactsLoaded
                ? state.contacts
                : (state as ContactsLoadingMore).contacts;

            final hasReachedMax = state is ContactsLoaded ? state.hasReachedMax : false;
            final isLoadingMore = state is ContactsLoadingMore;

            if (contacts.isEmpty) {
              return const Center(child: Text('No contacts found'));
            }

            return ListView.builder(
              controller: _scrollController,
              itemCount: contacts.length + (isLoadingMore || !hasReachedMax ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= contacts.length) {
                  // Show loading indicator only when actively loading more
                  if (isLoadingMore) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                  // Show nothing if we've reached max
                  return const SizedBox.shrink();
                }

                final contact = contacts[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: contact.avatarUrl != null
                        ? NetworkImage(contact.avatarUrl!)
                        : null,
                    child: contact.avatarUrl == null
                        ? Text(contact.name[0].toUpperCase())
                        : null,
                  ),
                  title: Text(contact.name),
                  subtitle: Text(contact.email),
                  trailing: Text(contact.phone),
                  onTap: () {
                    // Navigate to contact detail page
                  },
                );
              },
            );
          } else if (state is ContactError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Press refresh to load contacts'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to create contact page
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
