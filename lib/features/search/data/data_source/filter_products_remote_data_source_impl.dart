import 'package:bootx_app/core/model/product_model.dart';
import 'package:bootx_app/core/services/network/api_constance.dart';
import 'package:bootx_app/core/services/network/api_service.dart';
import 'package:bootx_app/features/search/data/data_source/filter_products_remote_data_source.dart';
import 'package:bootx_app/features/search/domain/entities/filter_params.dart';
import 'package:flutter/cupertino.dart';

class FilterProductsRemoteDataSourceImpl
    implements FilterProductsRemoteDataSource {
  final ApiService apiService;

  FilterProductsRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<ProductModel>> filterProducts(FilterParams params) async {
    final queryParameters = {
      if (params.minSize != null) 'minSize': params.minSize,
      if (params.maxSize != null) 'maxSize': params.maxSize,
      if (params.minPrice != null) 'minPrice': params.minPrice,
      if (params.maxPrice != null) 'maxPrice': params.maxPrice,
    };

    debugPrint('FILTER QUERY: $queryParameters');

    final response = await apiService.get(
      ApiConstance.filterProducts,
      queryParameters: queryParameters,
    );

    final responseMap = Map<String, dynamic>.from(response as Map);
    final productsList = responseMap['data'] as List;

    return productsList
        .map(
          (item) =>
              ProductModel.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }
}
