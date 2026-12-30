import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ur_comfort_app/common/shimmer/category/category_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/category_widgets/category_card.dart';

class CategoryListView extends StatelessWidget {
  final String? excludeCondition;

  const CategoryListView({
    super.key,
    this.excludeCondition,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomePageBloc, HomePageState, BlocStateData<CategoryModel>>(
      selector: (state) => state.categoryState,
      builder: (context, state) {
        return BlocStateDataBuilder(
          data: state,
          onLoading: CategoryShimmerList(),
          onSuccess: (state) {
            final filteredCategories = state!.category.where((category) {
              return excludeCondition == null || category.idName != excludeCondition;
            }).toList();

            return SizedBox(
              height: height(100),
              child: ListView.builder(
                itemCount: filteredCategories.length,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  return CategoryCard(
                    index: index,
                    category: filteredCategories[index],
                  )
                      .animate(delay: (150 * index).ms) // Apply delay directly
                      .fade(duration: 300.ms)
                      .slideX(begin: 0.2, curve: Curves.easeOut);
                },
              ),
            );
          },
        );
      },
    );
  }
}
