import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ur_comfort_app/common/shimmer/category/category_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/select_category/select_category_bloc.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/filter_category/filter_category_card.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/category_widgets/category_card.dart';

import '../../../../../core/di/injection.dart';
import '../../manager/filters/filters_bloc.dart';

class FiltersCategoryListView extends StatefulWidget {
  final String? excludeCondition;

  const FiltersCategoryListView({super.key, this.excludeCondition});

  @override
  State<FiltersCategoryListView> createState() =>
      _FiltersCategoryListViewState();
}

class _FiltersCategoryListViewState extends State<FiltersCategoryListView> {
  late SelectCategoryBloc selectCategoryBloc;

  @override
  void initState() {
    super.initState();
    selectCategoryBloc = getIt<SelectCategoryBloc>();
  }

  @override
  void dispose() {
    // Dispose if you're not planning to reuse the bloc from getIt
    selectCategoryBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: selectCategoryBloc,
      child: BlocSelector<HomePageBloc, HomePageState, BlocStateData<CategoryModel>>(
        selector: (state) => state.categoryState,
        builder: (context, state) {
          return BlocStateDataBuilder(
            data: state,
            onFailed: Container(),
            onLoading: CategoryShimmerList(),
            onSuccess: (state) {
              final filteredCategories = state!.category.where((category) {
                return widget.excludeCondition == null ||
                    category.idName != widget.excludeCondition;
              }).toList();

              return SizedBox(
                height: height(100),
                child: ListView.builder(
                  itemCount: filteredCategories.length,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return FilterCategoryCard(
                      index: index,
                      category: filteredCategories[index],
                    ).animate(delay: (140 * index).ms) // Apply delay directly
                        .fade(duration: 300.ms)
                        .slideX(begin: 0.2, curve: Curves.easeInOut);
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

