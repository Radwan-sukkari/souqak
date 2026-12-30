import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ur_comfort_app/common/main_button.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/app_state_bloc.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/core/di/injection.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/presentation/manager/filters/filters_bloc.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/filter_category/filter_category_list_view.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/valid.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';
import '../../../../common/app_bar/seond_app_bar.dart';
import '../../../../common/shimmer/filters/filters_shimmer.dart';
import '../widgets/min_max.dart';

class FilterPage extends StatefulWidget {
  static String name = "filter_page";
  static String path = "/filter_page";

  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  late HomePageBloc homePageBloc;
  late FiltersBloc filtersBloc;

  @override
  void initState() {
    homePageBloc = getIt<HomePageBloc>();
    homePageBloc.add(CategoryEvent());

    filtersBloc = getIt<FiltersBloc>()..add(GetFiltersEvent(type: "school"));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomePageBloc>.value(value: homePageBloc),
        BlocProvider<FiltersBloc>.value(value: filtersBloc),
      ],
      child: Scaffold(
        appBar: SecondAppBar(title: 'الفلترة'),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: width(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FiltersCategoryListView(excludeCondition: ""),
              Expanded(
                child: BlocSelector<
                  FiltersBloc,
                  FiltersState,
                  BlocStateData<GetFiltersModel>
                >(
                  selector: (state) => state.getFiltersState,
                  builder: (context, state) {
                    return BlocStateDataBuilder(
                      data: state,
                      onLoading: FiltersShimmer(),
                      onSuccess: (filters) {
                        final filterWidget = FilterHelper.buildFilterWidget(
                          filters!,
                        );
                        return filterWidget ?? SizedBox();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
