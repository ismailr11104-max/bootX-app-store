import 'package:equatable/equatable.dart';

class FilterParams extends Equatable {
  final double? minSize;
  final double? maxSize;
  final double? minPrice;
  final double? maxPrice;

  const FilterParams({
    this.minSize,
    this.maxSize,
    this.minPrice,
    this.maxPrice,
  });

  FilterParams copyWith({
    double? minSize,
    double? maxSize,
    double? minPrice,
    double? maxPrice,
  }) {
    return FilterParams(
      minSize: minSize ?? this.minSize,
      maxSize: maxSize ?? this.maxSize,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
    );
  }

  bool get isEmpty =>
      minSize == null &&
      maxSize == null &&
      minPrice == null &&
      maxPrice == null;

  @override
  List<Object?> get props => [minSize, maxSize, minPrice, maxPrice];
}
