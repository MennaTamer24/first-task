import 'package:fake_store_task/core/theme/theme_cubit.dart';
import 'package:fake_store_task/core/utils/api_services.dart';
import 'package:fake_store_task/features/products/data/repo/product_repo.dart';
import 'package:fake_store_task/features/products/data/repo/product_repo_implement.dart';
import 'package:fake_store_task/features/products/presentation/manager/product_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;
Future<void> init() async {
  sl.registerLazySingleton<ApiServices>(() => ApiServices());

  sl.registerLazySingleton<ProductRepo>(
    () => ProductRepoImplement(apiServices: sl()),
  );
  sl.registerFactory(() => ProductCubit(sl()));
  sl.registerFactory(() => ThemeCubit());
}
