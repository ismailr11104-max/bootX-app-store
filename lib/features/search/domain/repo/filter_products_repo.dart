import 'package:bootx_app/core/entity/product_entity.dart';
import 'package:bootx_app/core/error/failures.dart';
import 'package:bootx_app/features/search/domain/entities/filter_params.dart';
import 'package:dartz/dartz.dart';

abstract class FilterProductsRepo {
  Future<Either<Failure, List<ProductEntity>>> filterProducts(
    FilterParams params,
  );
}
