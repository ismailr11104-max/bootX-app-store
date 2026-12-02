<<<<<<< Updated upstream
=======
import 'package:bootx_app/core/wigets/custom_search_bar.dart';
import 'package:bootx_app/features/cart/presentation/controller/cart_bloc.dart';
import 'package:bootx_app/features/favorite/presentation/controller/favourite_bloc.dart';
>>>>>>> Stashed changes
import 'package:bootx_app/features/home/presentation/widget/category_bloc_view.dart';
import 'package:bootx_app/features/home/presentation/widget/custom_search_bar.dart';
import 'package:bootx_app/features/home/presentation/widget/product_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homebody extends StatelessWidget {
  const Homebody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
<<<<<<< Updated upstream
          child: Column(children: [CustomSearchBar(), CategoryBlocView()]),
=======
          child: Column(
            children: [
              CustomSearchBar(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<CartBloc>()),
                          BlocProvider.value(
                            value: context.read<FavouriteBloc>(),
                          ),
                        ],
                        child: const SearchPage(),
                      ),
                    ),
                  );
                },
                readOnly: true,
              ),
              CategoryBlocView(),
            ],
          ),
>>>>>>> Stashed changes
        ),
        ProductGridView(),
      ],
    );
  }
}
