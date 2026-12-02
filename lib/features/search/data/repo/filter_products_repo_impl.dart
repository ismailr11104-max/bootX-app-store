import 'package:bootx_app/core/entity/product_entity.dart';
import 'package:bootx_app/core/error/exceptions.dart';
import 'package:bootx_app/core/error/failures.dart';
import 'package:bootx_app/features/search/data/data_source/filter_products_remote_data_source.dart';
import 'package:bootx_app/features/search/domain/entities/filter_params.dart';
import 'package:bootx_app/features/search/domain/repo/filter_products_repo.dart';
import 'package:dartz/dartz.dart';

class FilterProductsRepoImpl implements FilterProductsRepo {
  final FilterProductsRemoteDataSource remoteDataSource;

  FilterProductsRepoImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<ProductEntity>>> filterProducts(
    FilterParams params,
  ) async {
    try {
      final products = await remoteDataSource.filterProducts(params);
      return Right(products);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ValidationException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
