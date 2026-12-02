import 'package:bootx_app/core/entity/product_entity.dart';
import 'package:bootx_app/features/search/domain/entities/filter_params.dart';
import 'package:equatable/equatable.dart';

sealed class SearchState extends Equatable {
  final List<String> history;
  final String query;
  final FilterParams activeFilters;

  const SearchState({
    this.history = const [],
    this.query = '',
    this.activeFilters = const FilterParams(),
  });

  @override
  List<Object?> get props => [history, query, activeFilters];
}

class SearchInitial extends SearchState {
  const SearchInitial({super.history, super.query, super.activeFilters});
}

class SearchLoading extends SearchState {
  const SearchLoading({super.history, super.query, super.activeFilters});
}

class SearchSuccess extends SearchState {
  final List<ProductEntity> products;

  const SearchSuccess({
    required this.products,
    super.history,
    super.query,
    super.activeFilters,
  });

  @override
  List<Object?> get props => [...super.props, products];
}

class SearchEmpty extends SearchState {
  const SearchEmpty({super.history, super.query, super.activeFilters});
}

class SearchError extends SearchState {
  final String message;

  const SearchError({
    required this.message,
    super.history,
    super.query,
    super.activeFilters,
  });

  @override
  List<Object?> get props => [...super.props, message];
}
