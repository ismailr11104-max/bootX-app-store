import 'package:bootx_app/features/search/domain/entities/filter_params.dart';
import 'package:equatable/equatable.dart';

sealed class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object?> get props => [];
}

// Search
class LoadSearchHistoryEvent extends SearchEvent {
  const LoadSearchHistoryEvent();
}

class SearchProductsEvent extends SearchEvent {
  final String query;

  const SearchProductsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

// Search History
class DeleteSearchHistoryEvent extends SearchEvent {
  final String query;

  const DeleteSearchHistoryEvent(this.query);

  @override
  List<Object?> get props => [query];
}

// Filters
class ApplyFiltersEvent extends SearchEvent {
  final FilterParams params;

  const ApplyFiltersEvent(this.params);

  @override
  List<Object?> get props => [params];
}

class ResetFiltersEvent extends SearchEvent {
  const ResetFiltersEvent();
}
