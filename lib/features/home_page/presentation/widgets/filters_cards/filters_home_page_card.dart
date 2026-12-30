import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';

import '../../manager/filter/filter_bloc.dart';
import 'filter_card_row.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'filter_card_row.dart';

class FiltersHomePageCard extends StatelessWidget {
  final int index;
  final Category category;
  final ValueChanged<String>? onChanged;

  const FiltersHomePageCard({
    super.key,
    required this.index,
    required this.category, this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeFilterBloc, HomeFilterState>(
      builder: (context, state) {
        final isSelected = state.index == index;
        return GestureDetector(
          onTap: () {
            context.read<HomeFilterBloc>().add(FilterHomeEvent(index: index));
            context.read<HomePageBloc>().add(
              UrgentEvent(type: category.idName),
            );
            context.read<HomePageBloc>().add(
              DiscountEvent(type: category.idName),
            );
            onChanged?.call(category.idName);

          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: index == 0 ? 0.0 : width(5)),
            child: Container(
              height: height(38),
              width: width(90),
              decoration: BoxDecoration(
                border:
                    isSelected
                        ? Border.all(
                          color: Theme.of(context).colorScheme.primary,
                          width: 1.6,
                        )
                        : null,
                color: Theme.of(context).primaryColor.withOpacity(0.22),
                borderRadius: BorderRadius.circular(40),
              ),
              child: FilterCardRow(category: category),
            ),
          ),
        );
      },
    );
  }
}
