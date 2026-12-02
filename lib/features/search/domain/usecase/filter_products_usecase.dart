import 'package:bootx_app/core/entity/product_entity.dart';
import 'package:bootx_app/core/error/failures.dart';
import 'package:bootx_app/features/search/domain/entities/filter_params.dart';
import 'package:bootx_app/features/search/domain/repo/filter_products_repo.dart';
import 'package:dartz/dartz.dart';

class FilterProductsUseCase {
  final FilterProductsRepo repository;

  FilterProductsUseCase(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call(FilterParams params) async {
    return await repository.filterProducts(params);
  }
}
