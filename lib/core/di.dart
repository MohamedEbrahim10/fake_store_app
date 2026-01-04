import 'package:get_it/get_it.dart';
import '../../features/products/data/repo/products_repo.dart';
import '../../features/products/data/web_services/products_api.dart';
import '../../features/products/logic/products_cubit.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> setupDI() async {
  // ---- API ----
  sl.registerLazySingleton<ProductsApi>(() => ProductsApi());

  // ---- Repository ----
  sl.registerLazySingleton<ProductsRepo>(
        () => ProductsRepo(sl()), // inject ProductsApi
  );

  // ---- Cubit ----
  sl.registerFactory(() => ProductsCubit(sl())); // inject ProductsRepo
}
