import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/contact_remote_datasource.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/repositories/contact_repository_impl.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/contact_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/get_contacts.dart';
import '../../domain/usecases/get_contact_by_id.dart';
import '../../domain/usecases/create_contact.dart';
import '../../domain/usecases/update_contact.dart';
import '../../domain/usecases/delete_contact.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/register.dart';
import '../../domain/usecases/logout.dart';
import '../../presentation/bloc/contact_bloc.dart';
import '../../presentation/bloc/auth_bloc.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(
    () => ContactBloc(
      getContacts: sl(),
      getContactById: sl(),
      createContact: sl(),
      updateContact: sl(),
      deleteContact: sl(),
    ),
  );

  sl.registerFactory(() => AuthBloc(login: sl(), register: sl(), logout: sl()));

  // Use cases - Contact
  sl.registerLazySingleton(() => GetContacts(sl()));
  sl.registerLazySingleton(() => GetContactById(sl()));
  sl.registerLazySingleton(() => CreateContact(sl()));
  sl.registerLazySingleton(() => UpdateContact(sl()));
  sl.registerLazySingleton(() => DeleteContact(sl()));

  // Use cases - Auth
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Register(sl()));
  sl.registerLazySingleton(() => Logout(sl()));

  // Repository
  sl.registerLazySingleton<ContactRepository>(() => ContactRepositoryImpl(sl()));

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()));

  // Data sources
  sl.registerLazySingleton<ContactRemoteDataSource>(() => ContactRemoteDataSourceImpl(sl()));

  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(sl()));

  sl.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSourceImpl(sl()));

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Network
  sl.registerLazySingleton(() => sl<DioClient>().dio);
  sl.registerLazySingleton(
    () => DioClient(
      baseUrl: 'https://api.example.com', // Replace with your API base URL
    ),
  );
}
