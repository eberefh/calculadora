import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'features/calculator/data/datasources/local_datasource.dart';
import 'features/calculator/data/repositories/settings_repository_impl.dart';
import 'features/calculator/domain/repositories/settings_repository.dart';
import 'features/calculator/domain/usecases/calculate_operation.dart';
import 'features/calculator/domain/usecases/scientific_operation.dart';
import 'features/calculator/presentation/cubit/calculator_cubit.dart';
import 'features/calculator/presentation/cubit/history_cubit.dart';
import 'features/calculator/presentation/cubit/memory_cubit.dart';
import 'features/settings/presentation/cubit/theme_cubit.dart';

/// Contenedor de inyección de dependencias
final GetIt sl = GetIt.instance;

/// Inicializa todas las dependencias
Future<void> initDependencies() async {
  // ====== EXTERNAL ======
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // ====== DATA SOURCES ======
  sl.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(prefs: sl()),
  );

  // ====== REPOSITORIES ======
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(localDataSource: sl()),
  );

  // ====== USE CASES ======
  sl.registerLazySingleton(() => CalculateOperation());
  sl.registerLazySingleton(() => CalculateScientificFunction());

  // ====== CUBITS ======
  sl.registerFactory(
    () => CalculatorCubit(
      calculateOperation: sl(),
      scientificOperation: sl(),
    ),
  );

  sl.registerFactory(
    () => HistoryCubit(repository: sl()),
  );

  sl.registerFactory(
    () => MemoryCubit(repository: sl()),
  );

  sl.registerFactory(
    () => ThemeCubit(repository: sl()),
  );
}
