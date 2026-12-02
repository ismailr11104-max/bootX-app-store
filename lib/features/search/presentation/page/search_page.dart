import 'package:bootx_app/core/services/service_locator/setup_service_locator.dart';
import 'package:bootx_app/core/wigets/custom_app_bar.dart';
import 'package:bootx_app/features/search/presentation/controller/search_bloc/search_bloc.dart';
import 'package:bootx_app/features/search/presentation/controller/search_bloc/search_event.dart';
import 'package:bootx_app/features/search/presentation/widget/search_bloc_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  static const searchRoute = '/search';

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<SearchBloc>()..add(const LoadSearchHistoryEvent()),
        ),
      ],
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Search'),
        body: const SafeArea(child: SearchBlocView()),
      ),
    );
  }
}
