import 'package:bootx_app/core/model/product_model.dart';
import 'package:bootx_app/features/search/domain/entities/filter_params.dart';

abstract class FilterProductsRemoteDataSource {
  Future<List<ProductModel>> filterProducts(FilterParams params);
}
