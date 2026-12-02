import 'package:bootx_app/features/search/domain/usecase/filter_products_usecase.dart';
import 'package:bootx_app/features/search/domain/usecase/search_history_usecases.dart';
import 'package:bootx_app/features/search/domain/usecase/search_products_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchProductsUseCase searchProductsUseCase;
  final GetSearchHistoryUseCase getSearchHistoryUseCase;
  final SaveSearchQueryUseCase saveSearchQueryUseCase;
  final DeleteSearchQueryUseCase deleteSearchQueryUseCase;
  final FilterProductsUseCase filterProductsUseCase;

  SearchBloc({
    required this.searchProductsUseCase,
    required this.getSearchHistoryUseCase,
    required this.saveSearchQueryUseCase,
    required this.deleteSearchQueryUseCase,
    required this.filterProductsUseCase,
  }) : super(const SearchInitial()) {
    on<LoadSearchHistoryEvent>(_onLoadSearchHistory);
    on<SearchProductsEvent>(_onSearchProducts);
    on<DeleteSearchHistoryEvent>(_onDeleteSearchHistory);
    on<ApplyFiltersEvent>(_onApplyFilters);
    on<ResetFiltersEvent>(_onResetFilters);

    add(const LoadSearchHistoryEvent());
  }

  Future<void> _onLoadSearchHistory(
    LoadSearchHistoryEvent event,
    Emitter<SearchState> emit,
  ) async {
    final result = await getSearchHistoryUseCase();

    result.fold(
      (failure) {
        emit(SearchError(message: failure.message, history: state.history));
      },
      (history) {
        emit(SearchInitial(history: history));
      },
    );
  }

  Future<void> _onSearchProducts(
    SearchProductsEvent event,
    Emitter<SearchState> emit,
  ) async {
    final query = event.query.trim();

    if (query.isEmpty) {
      add(const LoadSearchHistoryEvent());
      return;
    }

    await saveSearchQueryUseCase(query);

    final historyResult = await getSearchHistoryUseCase();

    final updatedHistory = historyResult.fold(
      (failure) => state.history,
      (history) => history,
    );

    final result = await searchProductsUseCase(query);

    result.fold(
      (failure) {
        emit(SearchError(message: failure.message, history: updatedHistory));
      },
      (products) {
        if (products.isEmpty) {
          emit(SearchEmpty(query: query, history: updatedHistory));
        } else {
          emit(
            SearchSuccess(
              products: products,
              query: query,
              history: updatedHistory,
            ),
          );
        }
      },
    );
  }

  Future<void> _onDeleteSearchHistory(
    DeleteSearchHistoryEvent event,
    Emitter<SearchState> emit,
  ) async {
    final result = await deleteSearchQueryUseCase(event.query);

    await result.fold(
      (failure) async {
        emit(SearchError(message: failure.message, history: state.history));
      },
      (_) async {
        final historyResult = await getSearchHistoryUseCase();
        historyResult.fold(
          (failure) {
            emit(SearchError(message: failure.message, history: state.history));
          },
          (history) {
            emit(SearchInitial(history: history));
          },
        );
      },
    );
  }

  Future<void> _onApplyFilters(
    ApplyFiltersEvent event,
    Emitter<SearchState> emit,
  ) async {
    emit(const SearchLoading());

    final result = await filterProductsUseCase(event.params);

    result.fold(
      (failure) {
        emit(SearchError(message: failure.message));
      },
      (products) {
        if (products.isEmpty) {
          emit(const SearchEmpty(query: ''));
        } else {
          emit(
            SearchSuccess(
              products: products,
              query: '',
              history: state.history,
            ),
          );
        }
      },
    );
  }

  Future<void> _onResetFilters(
    ResetFiltersEvent event,
    Emitter<SearchState> emit,
  ) async {
    emit(const SearchInitial());
    add(const LoadSearchHistoryEvent());
  }
}
