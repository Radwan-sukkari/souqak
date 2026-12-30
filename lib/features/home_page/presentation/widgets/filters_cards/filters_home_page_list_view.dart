import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';

import '../../../../../common/shimmer/home_page_filters/home_page_filters_list_shimmer.dart';
import '../../manager/filter/filter_bloc.dart';
import 'filters_home_page_card.dart';

class FiltersHomePageListView extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const FiltersHomePageListView({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeFilterBloc(),
      child: BlocSelector<HomePageBloc, HomePageState, BlocStateData<CategoryModel>>(
        selector: (state) => state.categoryState,
        builder: (context, state) {
          return BlocStateDataBuilder(
            data: state,
            onLoading: HomePageFiltersListShimmer(),
            onSuccess: (state) {
              final filteredCategories = state!.category.where((c) => c.idName != 'school').toList();
              return SizedBox(
                height: height(37),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredCategories.length,
                  itemBuilder: (context, index) {
                    return FiltersHomePageCard(
                      index: index,
                      category: filteredCategories[index],
                      onChanged: onChanged,
                    ).animate(delay: (170 * index).ms) // Apply delay directly
                        .fade(duration: 300.ms)
                        .slideX(begin: 0.2, curve: Curves.easeInOut);;
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
