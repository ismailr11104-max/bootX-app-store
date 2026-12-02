import 'package:bootx_app/core/services/network/api_dio_config.dart';
import 'package:bootx_app/core/services/network/api_service.dart';
import 'package:bootx_app/core/services/network/api_service_impl.dart';
import 'package:bootx_app/features/auth/data/date_sourse/sign_in_remote_data_source.dart';
import 'package:bootx_app/features/auth/data/date_sourse/sign_in_remote_data_source_impl.dart';
import 'package:bootx_app/features/auth/data/date_sourse/sign_up_remote_data_source.dart';
import 'package:bootx_app/features/auth/data/date_sourse/sign_up_remote_data_source_impl.dart';
import 'package:bootx_app/features/auth/data/repo/sign_in_repository_impl.dart';
import 'package:bootx_app/features/auth/data/repo/sign_up_repository_impl.dart';
import 'package:bootx_app/features/auth/domain/repo/sign_in_repository.dart';
import 'package:bootx_app/features/auth/domain/repo/sign_up_repository.dart';
import 'package:bootx_app/features/auth/presentation/bloc/sign_in_bloc/sign_in_bloc.dart';
import 'package:bootx_app/features/auth/presentation/bloc/sign_up_bloc/sign_up_bloc.dart';
import 'package:bootx_app/features/home/data/data_source/category_remote_data_source.dart';
import 'package:bootx_app/features/home/data/data_source/category_remote_data_source_impl.dart';
import 'package:bootx_app/features/home/data/data_source/product_remote_data_source.dart';
import 'package:bootx_app/features/home/data/data_source/product_remote_data_source_impl.dart';
import 'package:bootx_app/features/home/data/repo/category_repository_impl.dart';
import 'package:bootx_app/features/home/data/repo/product_repository_impl.dart';
import 'package:bootx_app/features/home/domain/repo/category_repository.dart';
import 'package:bootx_app/features/home/domain/repo/product_repository.dart';
import 'package:bootx_app/features/home/domain/usecase/get_categories_usecase.dart';
import 'package:bootx_app/features/home/domain/usecase/get_product_usecase.dart';
import 'package:bootx_app/features/home/presentation/controller/bloc_category/bloc_category_bloc.dart';
import 'package:bootx_app/features/home/presentation/controller/bloc_product/product_bloc.dart';
<<<<<<< Updated upstream
=======
import 'package:bootx_app/features/product_details/data/data_source/product_details_remote_data_source.dart';
import 'package:bootx_app/features/product_details/data/data_source/product_details_remote_data_source_impl.dart';
import 'package:bootx_app/features/product_details/data/repo/product_details_repository_impl.dart';
import 'package:bootx_app/features/product_details/domain/repo/product_details_repositor.dart';
import 'package:bootx_app/features/product_details/domain/usecade/get_product_details_usecase.dart';
import 'package:bootx_app/features/product_details/presentation/controller/product_detlais_bloc.dart';
import 'package:bootx_app/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:bootx_app/features/profile/data/data_source/profile_remote_data_source_impl.dart';
import 'package:bootx_app/features/profile/data/repo/profile_repository_impl.dart';
import 'package:bootx_app/features/profile/domain/repo/profile_repository.dart';
import 'package:bootx_app/features/profile/domain/usecase/get_profile_usecase.dart';
import 'package:bootx_app/features/profile/domain/usecase/update_profile_usecase.dart';
import 'package:bootx_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:bootx_app/features/search/data/data_source/filter_products_remote_data_source.dart';
import 'package:bootx_app/features/search/data/data_source/filter_products_remote_data_source_impl.dart';
import 'package:bootx_app/features/search/data/data_source/search_history_local_data_source.dart';
import 'package:bootx_app/features/search/data/data_source/search_history_local_data_source_impl.dart';
import 'package:bootx_app/features/search/data/data_source/search_remote_data_source.dart';
import 'package:bootx_app/features/search/data/data_source/search_remote_data_source_impl.dart';
import 'package:bootx_app/features/search/data/repo/filter_products_repo_impl.dart';
import 'package:bootx_app/features/search/data/repo/search_history_repository_impl.dart';
import 'package:bootx_app/features/search/data/repo/search_repository_impl.dart';
import 'package:bootx_app/features/search/domain/repo/filter_products_repo.dart';
import 'package:bootx_app/features/search/domain/repo/search_history_repository.dart';
import 'package:bootx_app/features/search/domain/repo/search_repository.dart';
import 'package:bootx_app/features/search/domain/usecase/filter_products_usecase.dart';
import 'package:bootx_app/features/search/domain/usecase/search_history_usecases.dart';
import 'package:bootx_app/features/search/domain/usecase/search_products_usecase.dart';
import 'package:bootx_app/features/search/presentation/controller/search_bloc/search_bloc.dart';
>>>>>>> Stashed changes
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // Core
<<<<<<< Updated upstream
  getIt.registerLazySingleton<Dio>(() => ApiDioConfig.createDio());
=======
  getIt.registerLazySingleton<PrefManger>(() => PrefManger.SharedPrefManger());
  getIt.registerLazySingleton<Dio>(
        () => ApiDioConfig.createDio(getIt<PrefManger>()),
  );
>>>>>>> Stashed changes
  getIt.registerLazySingleton<ApiService>(() => ApiServiceImpl(getIt<Dio>()));

  // Sign In Feature
  getIt.registerLazySingleton<SignInRemoteDataSource>(
        () => SignInRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<SignInRepository>(
<<<<<<< Updated upstream
    () =>
        SignInRepositoryImpl(remoteDataSource: getIt<SignInRemoteDataSource>()),
=======
        () =>
        SignInRepositoryImpl(
          remoteDataSource: getIt<SignInRemoteDataSource>(),
          prefManger: getIt<PrefManger>(),
        ),
>>>>>>> Stashed changes
  );
  getIt.registerFactory<SignInBloc>(
        () => SignInBloc(getIt<SignInRepository>()),
  );

  // Sign Up Feature
  getIt.registerLazySingleton<SignUpRemoteDataSource>(
        () => SignUpRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<SignUpRepository>(
<<<<<<< Updated upstream
    () =>
        SignUpRepositoryImpl(remoteDataSource: getIt<SignUpRemoteDataSource>()),
=======
        () =>
        SignUpRepositoryImpl(
          remoteDataSource: getIt<SignUpRemoteDataSource>(),
          prefManger: getIt<PrefManger>(),
        ),
>>>>>>> Stashed changes
  );
  getIt.registerFactory<SignUpBloc>(
        () => SignUpBloc(repository: getIt<SignUpRepository>()),
  );

  // Category Feature
  getIt.registerLazySingleton<CategoryRemoteDataSource>(
        () => CategoryRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<CategoryRepository>(
        () => CategoryRepositoryImpl(getIt<CategoryRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetCategoriesUseCase>(
        () => GetCategoriesUseCase(getIt<CategoryRepository>()),
  );
  getIt.registerFactory<CategoryBloc>(
        () => CategoryBloc(getCategoriesUseCase: getIt<GetCategoriesUseCase>()),
  );

  // Product Feature
  getIt.registerLazySingleton<ProductRemoteDataSource>(
        () => ProductRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<ProductRepository>(
        () => ProductRepositoryImpl(getIt<ProductRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetProductUseCase>(
        () => GetProductUseCase(getIt<ProductRepository>()),
  );
  getIt.registerFactory<ProductBloc>(
        () => ProductBloc(getProductUseCase: getIt<GetProductUseCase>()),
  );
<<<<<<< Updated upstream
=======

  // Search Feature
  getIt.registerLazySingleton<SearchRemoteDataSource>(
        () => SearchRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<SearchRepository>(
        () =>
        SearchRepositoryImpl(remoteDataSource: getIt<SearchRemoteDataSource>()),
  );
  getIt.registerLazySingleton<SearchProductsUseCase>(
        () => SearchProductsUseCase(getIt<SearchRepository>()),
  );
  getIt.registerLazySingleton<SearchHistoryLocalDataSource>(
        () => SearchHistoryLocalDataSourceImpl(prefManger: getIt<PrefManger>()),
  );
  getIt.registerLazySingleton<SearchHistoryRepository>(
        () =>
        SearchHistoryRepositoryImpl(
          localDataSource: getIt<SearchHistoryLocalDataSource>(),
        ),
  );
  getIt.registerLazySingleton<GetSearchHistoryUseCase>(
        () => GetSearchHistoryUseCase(getIt<SearchHistoryRepository>()),
  );
  getIt.registerLazySingleton<SaveSearchQueryUseCase>(
        () => SaveSearchQueryUseCase(getIt<SearchHistoryRepository>()),
  );
  getIt.registerLazySingleton<DeleteSearchQueryUseCase>(
        () => DeleteSearchQueryUseCase(getIt<SearchHistoryRepository>()),
  );

  getIt.registerLazySingleton<FilterProductsRemoteDataSource>(
        () => FilterProductsRemoteDataSourceImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<FilterProductsRepo>(
        () => FilterProductsRepoImpl(getIt<FilterProductsRemoteDataSource>()),
  );

  getIt.registerLazySingleton<FilterProductsUseCase>(
        () => FilterProductsUseCase(getIt<FilterProductsRepo>()),
  );
  getIt.registerFactory<SearchBloc>(
        () =>
        SearchBloc(
          searchProductsUseCase: getIt<SearchProductsUseCase>(),
          getSearchHistoryUseCase: getIt<GetSearchHistoryUseCase>(),
          saveSearchQueryUseCase: getIt<SaveSearchQueryUseCase>(),
          deleteSearchQueryUseCase: getIt<DeleteSearchQueryUseCase>(),
          filterProductsUseCase: getIt<FilterProductsUseCase>(),
        ),
  );

  // Product Details Feature
  getIt.registerLazySingleton<ProductDetailsRemoteDataSource>(
        () => ProductDetailsRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<ProductDetailsRepository>(
        () =>
        ProductDetailsRepositoryImpl(getIt<ProductDetailsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetProductDetailsUseCase>(
        () => GetProductDetailsUseCase(getIt<ProductDetailsRepository>()),
  );
  getIt.registerFactory<ProductDetailsBloc>(
        () => ProductDetailsBloc(getIt<GetProductDetailsUseCase>()),
  );

  // Favourite Feature
  getIt.registerLazySingleton<FavouriteRemoteDataSource>(
        () => FavouriteRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<FavouriteRepository>(
        () => FavouriteRepositoryImpl(getIt<FavouriteRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetFavouritesUseCase>(
        () => GetFavouritesUseCase(getIt<FavouriteRepository>()),
  );
  getIt.registerLazySingleton<RemoveFavouriteUseCase>(
        () => RemoveFavouriteUseCase(getIt<FavouriteRepository>()),
  );
  getIt.registerLazySingleton<AddFavouriteUseCase>(
        () => AddFavouriteUseCase(getIt<FavouriteRepository>()),
  );
  getIt.registerFactory<FavouriteBloc>(
        () =>
        FavouriteBloc(
          getFavouritesUseCase: getIt<GetFavouritesUseCase>(),
          addFavouriteUseCase: getIt<AddFavouriteUseCase>(),
          removeFavouriteUseCase: getIt<RemoveFavouriteUseCase>(),
        ),
  );

  // Cart Feature
  getIt.registerLazySingleton<CartRemoteDataSource>(
        () => CartRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<CartRepository>(
        () => CartRepositoryImpl(getIt<CartRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetCartUseCase>(
        () => GetCartUseCase(getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<AddToCartUseCase>(
        () => AddToCartUseCase(getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<UpdateCartItemUseCase>(
        () => UpdateCartItemUseCase(getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<RemoveCartItemUseCase>(
        () => RemoveCartItemUseCase(getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<ClearCartUseCase>(
        () => ClearCartUseCase(getIt<CartRepository>()),
  );
  getIt.registerFactory<CartBloc>(
        () =>
        CartBloc(
          getCart: getIt<GetCartUseCase>(),
          addToCart: getIt<AddToCartUseCase>(),
          updateCartItem: getIt<UpdateCartItemUseCase>(),
          removeCartItem: getIt<RemoveCartItemUseCase>(),
          clearCart: getIt<ClearCartUseCase>(),
        ),
  );

  // Profile Feature
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
        () => ProfileRemoteDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
        () => ProfileRepositoryImpl(getIt<ProfileRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetProfileUseCase>(
        () => GetProfileUseCase(getIt<ProfileRepository>()),
  );
  getIt.registerLazySingleton<UpdateProfileUseCase>(
        () => UpdateProfileUseCase(getIt<ProfileRepository>()),
  );
  getIt.registerFactory<ProfileBloc>(
        () =>
        ProfileBloc(
          getProfileUseCase: getIt<GetProfileUseCase>(),
          updateProfileUseCase: getIt<UpdateProfileUseCase>(),
          prefManger: getIt<PrefManger>(),
        ),
  );
>>>>>>> Stashed changes
}
