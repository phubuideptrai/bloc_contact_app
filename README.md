# BLoC Contact App

A Flutter contact management application built with BLoC pattern for state management, demonstrating clean architecture principles and modern Flutter development practices.

## Features

- **Authentication**
  - User login with email/password
  - Auto-login on app restart (saved user session)
  - Persistent login state using SharedPreferences
  - Logout functionality

- **Contact Management**
  - View contacts list
  - Search contacts by name, email, or phone
  - Infinite scroll with pagination (10 items per page)
  - Auto-load more contacts when scrolling to bottom

- **UI/UX**
  - Material Design 3
  - Loading indicators
  - Error handling with user-friendly messages
  - Responsive layouts
  - Empty state handling

## Architecture

This app follows the **BLoC (Business Logic Component)** pattern with a simplified clean architecture approach:

```
lib/
├── blocs/                      # Business Logic Components
│   ├── auth/
│   │   ├── auth_bloc.dart
│   │   ├── auth_event.dart
│   │   └── auth_state.dart
│   └── contacts/
│       ├── contacts_bloc.dart
│       ├── contacts_event.dart
│       └── contacts_state.dart
├── models/                     # Data models
│   ├── user.dart
│   └── contact.dart
├── repositories/               # Data layer
│   └── auth_repository.dart
├── screens/                    # UI screens
│   ├── login_screen.dart
│   └── contacts_screen.dart
├── widgets/                    # Reusable widgets
│   └── contact_card.dart
└── main.dart                   # App entry point
```

### Architecture Layers

1. **Presentation Layer** (`screens/`, `widgets/`)
   - UI components and screens
   - Listens to BLoC state changes
   - Dispatches events to BLoC

2. **Business Logic Layer** (`blocs/`)
   - Handles application logic
   - Processes events and emits states
   - Manages data flow between UI and data layer

3. **Data Layer** (`repositories/`, `models/`)
   - Data persistence (SharedPreferences)
   - Data models and serialization
   - Mock data generation

## Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.3          # State management
  equatable: ^2.0.5             # Value equality
  shared_preferences: ^2.2.2    # Local storage
  dio: ^5.4.0                   # HTTP client (for future API integration)
  get_it: ^7.6.4                # Dependency injection
  dartz: ^0.10.1                # Functional programming utilities
```

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator / Android Emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd bloc_contact_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## How to Use

### Login
1. Launch the app
2. Enter any email and password (mock authentication accepts any non-empty credentials)
3. Click "Login" button
4. You'll be redirected to the Contacts screen
5. Next time you open the app, you'll be automatically logged in

### View Contacts
- Contacts are displayed in a scrollable list
- Initially shows 10 contacts
- Scroll to the bottom to load more contacts (pagination)
- Total of 50 mock contacts available

### Search Contacts
1. Use the search bar at the top
2. Type to search by name, email, or phone number
3. Results update in real-time
4. Clear search using the "X" button

### Logout
1. Click the logout icon in the app bar
2. You'll be redirected to the login screen
3. Your session will be cleared

## State Management

### BLoC Pattern
The app uses the BLoC pattern for state management:

- **Events**: User actions (LoginRequested, LoadContacts, SearchContacts, etc.)
- **States**: UI states (Loading, Loaded, Error, Authenticated, etc.)
- **BLoC**: Processes events and emits states

### Example Flow

```
User Action → Event → BLoC → State → UI Update
     ↓           ↓       ↓       ↓        ↓
  Tap Login  LoginReq  AuthBloc Loading  Show Loader
                                  ↓
                              Authenticated → Navigate to Contacts
```

## Key Features Implementation

### Auto-Login
- User data saved to SharedPreferences after successful login
- On app start, `CheckAuthStatus` event is triggered
- If saved user exists, auto-navigate to Contacts screen
- See: `lib/blocs/auth/auth_bloc.dart:16-29`, `lib/main.dart:29`

### Infinite Scroll Pagination
- ScrollController detects when user scrolls to 90% of list
- Triggers `LoadMoreContacts` event
- BLoC loads next page (10 items) and appends to existing list
- Shows loading indicator at bottom while fetching
- See: `lib/screens/contacts_screen.dart:36-47`, `lib/blocs/contacts/contacts_bloc.dart:72-111`

### Real-time Search
- Search field triggers `SearchContacts` event on text change
- BLoC filters contacts locally (name, email, phone)
- No debouncing (instant results)
- See: `lib/screens/contacts_screen.dart:70-73`, `lib/blocs/contacts/contacts_bloc.dart:46-70`

## Project Structure Highlights

- **Separation of Concerns**: UI, Business Logic, and Data are separated
- **Single Responsibility**: Each BLoC handles one feature
- **Immutable States**: Using Equatable for value equality
- **Dependency Injection**: Ready for DI container integration
- **Mock Data**: 50 generated contacts for testing pagination

## Future Enhancements

- [ ] Real API integration (replace mock data)
- [ ] Add/Edit/Delete contact functionality
- [ ] Contact details screen
- [ ] Contact categories/groups
- [ ] Favorite contacts
- [ ] Dark mode support
- [ ] Unit and integration tests
- [ ] Error retry mechanisms
- [ ] Offline support with local database

## License

This project is a demonstration app for learning purposes.

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [BLoC Library](https://bloclibrary.dev/)
- [Flutter BLoC Package](https://pub.dev/packages/flutter_bloc)
