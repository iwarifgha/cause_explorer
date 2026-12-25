import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cause_explorer/repositories/auth_repository.dart';
import 'package:cause_explorer/repositories/cause_repository.dart';
import 'package:cause_explorer/repositories/kindred_cause_repository.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/repositories/support_repository.dart';
import 'package:cause_explorer/repositories/contribution_repository.dart';
import 'package:cause_explorer/repositories/profile_repository.dart';
import 'package:cause_explorer/repositories/notification_repository.dart';
import 'package:cause_explorer/services/cause_service.dart';
import 'package:cause_explorer/services/local_storage_service.dart';
import 'package:cause_explorer/services/secure_storage_service.dart';
import 'package:cause_explorer/view_model/auth_view_model.dart';
import 'package:cause_explorer/view_model/causes_vm.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:cause_explorer/view_model/support_vm.dart';
import 'package:cause_explorer/view_model/contribution_history_vm.dart';
import 'package:cause_explorer/view_model/profile_vm.dart';
import 'package:cause_explorer/view_model/notifications_vm.dart';

final locator = GetIt.instance;

Future<void> setupLocator() async {
  if (locator.isRegistered<SharedPreferences>()) {
    return;
  }

  final preferences = await SharedPreferences.getInstance();
  locator.registerSingleton<SharedPreferences>(preferences);
  locator.registerLazySingleton<FlutterSecureStorage>(FlutterSecureStorage.new);
  locator.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(locator<FlutterSecureStorage>()),
  );
  locator.registerLazySingleton<AuthRepository>(
    () => AuthRepository(secureStorage: locator<SecureStorageService>()),
  );
  locator.registerLazySingleton<Dio>(() {
    final baseUrl = const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://jsonplaceholder.typicode.com',
    );
    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            final token = await locator<AuthRepository>().readToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
            handler.next(options);
          } on Exception catch (error) {
            handler.reject(
              DioException(
                requestOptions: options,
                error: error,
                message: 'Unable to read the session token.',
              ),
            );
          }
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            final result = await locator<AuthRepository>().clearSession();
            if (result case Failure<void>(:final message)) {
              handler.next(
                error.copyWith(message: '$message ${error.message}'),
              );
              return;
            }
          }
          handler.next(error);
        },
      ),
    );
    return dio;
  });
  locator.registerLazySingleton<LocalStorageService>(
    () => LocalStorageService(locator<SharedPreferences>()),
  );
  locator.registerLazySingleton<CauseService>(
    () => CauseService(dio: locator<Dio>()),
  );
  locator.registerLazySingleton<CauseRepository>(
    () => CauseRepository(
      causeService: locator<CauseService>(),
      localStorage: locator<LocalStorageService>(),
    ),
  );
  locator.registerLazySingleton<KindredCauseRepository>(
    KindredCauseRepository.new,
  );
  locator.registerLazySingleton<SupportRepository>(SupportRepository.new);
  locator.registerLazySingleton<ContributionRepository>(
    ContributionRepository.new,
  );
  locator.registerLazySingleton<ProfileRepository>(ProfileRepository.new);
  locator.registerLazySingleton<NotificationRepository>(
    NotificationRepository.new,
  );
  locator.registerFactory<AuthViewModel>(
    () => AuthViewModel(authRepository: locator<AuthRepository>()),
  );
  locator.registerFactory<CausesViewModel>(
    () => CausesViewModel(causeRepository: locator<CauseRepository>()),
  );
  locator.registerFactory<KindredCausesViewModel>(
    () => KindredCausesViewModel(repository: locator<KindredCauseRepository>()),
  );
  locator.registerFactory<SupportViewModel>(
    () => SupportViewModel(repository: locator<SupportRepository>()),
  );
  locator.registerFactory<ContributionHistoryViewModel>(
    () => ContributionHistoryViewModel(
      repository: locator<ContributionRepository>(),
    ),
  );
  locator.registerFactory<ProfileViewModel>(
    () => ProfileViewModel(repository: locator<ProfileRepository>()),
  );
  locator.registerFactory<NotificationsViewModel>(
    () => NotificationsViewModel(repository: locator<NotificationRepository>()),
  );
}
