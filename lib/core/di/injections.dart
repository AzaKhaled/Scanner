import 'package:get_it/get_it.dart';
import 'package:scaner/core/utils/cubits/theme/theme_cubit.dart';
import 'package:scaner/feuture/history/presentation/cubit/history/history_cubit.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> initInjections() async {
  final sharedPref = await SharedPreferences.getInstance();

  // Core
  sl.registerLazySingleton<SharedPreferences>(() => sharedPref);

  sl.registerFactory<ScannerCubit>(() => ScannerCubit());

  sl.registerFactory<HistoryCubit>(() => HistoryCubit());

  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
}
