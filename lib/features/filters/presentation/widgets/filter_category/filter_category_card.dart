import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/filters/filters_bloc.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/select_category/select_category_bloc.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';

import '../../../../home_page/presentation/widgets/category_widgets/category_card_container_content.dart';

class FilterCategoryCard extends StatelessWidget {
  final int index;
  final Category category;

  const FilterCategoryCard({
    super.key,
    required this.index,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectCategoryBloc, SelectCategoryState>(
      builder: (context, state) {
        final isSelected = state.index == index;

        return GestureDetector(

          onTap: () {
            context.read<FiltersBloc>().add(
              GetFiltersEvent(type: category.idName),
            );
            context.read<SelectCategoryBloc>().add(
              FilterHomeEvent(index: index, idName: category.idName),
            );

          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: index == 0 ? 0.0 : 8,
              vertical: 8,
            ),
            child: Container(
              height: height(95),
              width: width(80),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color:
                      isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Colors.transparent,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 4.0,
                    spreadRadius: 0,
                    offset: Offset(0, 1),
                    color: Theme.of(
                      context,
                    ).colorScheme.shadow.withValues(alpha: 0.22),
                  ),
                ],
              ),
              child: CategoryCardContainerContent(category: category),
            ),
          ),
        );
      },
    );
  }
}

//    final selectedCategory = context.read<HomeFilterBloc>().state.selectedIdName;
