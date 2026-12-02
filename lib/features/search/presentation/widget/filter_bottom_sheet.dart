
import 'package:bootx_app/core/wigets/custom_button.dart';
import 'package:bootx_app/features/search/domain/entities/filter_params.dart';
import 'package:bootx_app/features/search/presentation/controller/search_bloc/search_bloc.dart';
import 'package:bootx_app/features/search/presentation/controller/search_bloc/search_event.dart';
import 'package:bootx_app/features/search/presentation/widget/filter_Price_section.dart';
import 'package:bootx_app/features/search/presentation/widget/filter_actions.dart';
import 'package:bootx_app/features/search/presentation/widget/filter_size_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FilterBottomSheet extends StatefulWidget {
  final FilterParams initialFilters;

  const FilterBottomSheet({super.key, required this.initialFilters});

  static void show(BuildContext context) {
    final searchBloc = context.read<SearchBloc>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => BlocProvider.value(
        value: searchBloc,
        child: FilterBottomSheet(
          initialFilters: searchBloc.state.activeFilters,
        ),
      ),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  static const double minPrice = 16;
  static const double maxPrice = 350;

  double? selectedSize;
  late RangeValues priceRange;

  @override
  void initState() {
    super.initState();

    selectedSize = widget.initialFilters.minSize;

    priceRange = RangeValues(
      widget.initialFilters.minPrice ?? minPrice,
      widget.initialFilters.maxPrice ?? maxPrice,
    );
  }

  void resetFilters() {
    setState(() {
      selectedSize = null;
      priceRange = const RangeValues(minPrice, maxPrice);
    });

    context.read<SearchBloc>().add(const ResetFiltersEvent());

    Navigator.pop(context);
  }

  void applyFilters() {
    final isPriceChanged =
        priceRange.start != minPrice || priceRange.end != maxPrice;

    final params = FilterParams(
      minSize: selectedSize,
      maxSize: selectedSize,
      minPrice: isPriceChanged ? priceRange.start : null,
      maxPrice: isPriceChanged ? priceRange.end : null,
    );

    context.read<SearchBloc>().add(ApplyFiltersEvent(params));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilterActions(onReset: resetFilters),
            const SizedBox(height: 24),
            FilterActions(onReset: resetFilters),

            const SizedBox(height: 24),
            FilterSizeSection(
              selectedSize: selectedSize,
              onSizeSelected: (size) {
                setState(() => selectedSize = size);
              },
            ),
            const SizedBox(height: 24),

            const SizedBox(height: 24),
            FilterPriceSection(
              priceRange: priceRange,
              onPriceChanged: (values) {
                setState(() => priceRange = values);
              },
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: CustomButton(text: 'Apply', onPressed: applyFilters),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: applyFilters,
                child: const Text('Apply'),
              ),

            ),
          ],
        ),
      ),
    );
  }
}
