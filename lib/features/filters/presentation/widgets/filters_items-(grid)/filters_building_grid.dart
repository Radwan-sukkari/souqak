import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/animations/colum_animations.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/filter_widget.dart';
import '../../../../../common/main_button.dart';
import '../../pages/filters_result_page.dart';
import '../min_max.dart';

class FiltersBuildingGrid extends StatefulWidget {
  final BuildingFilters? buildingFilters;

  const FiltersBuildingGrid({super.key, required this.buildingFilters});

  @override
  State<FiltersBuildingGrid> createState() => _FiltersBuildingGridState();
}

class _FiltersBuildingGridState extends State<FiltersBuildingGrid> {
  double? selectedMin;
  double? selectedMax;
  List selectedType = [];
  List selectedBrand = [];

  void _onSubmitFilters() {
    List<List<String>> filters = [];

    for (var type in selectedType) {
      filters.add(['type', type.toString()]);
    }

    for (var brand in selectedBrand) {
      filters.add(['brand', brand.toString()]);
    }

    print("Filters to send as List<List>: $filters");

    context.goNamed(
      FiltersResultPage.name,
      extra: {
        'filters': filters,
        'type': "building",
        'minPrice': selectedMin?.toInt(),
        'maxPrice': selectedMax?.toInt(),
      },
    );
  }

  void _handleAreaChanged(RangeValues values) {
    setState(() {
      selectedMin = values.start;
      selectedMax = values.end;
    });

    print('Min: $selectedMin, Max: $selectedMax');
  }

  @override
  Widget build(BuildContext context) {
    return ColumnAnimations(
      duration: 400,
      curve: Curves.easeInCubic,
      verticalOffset: 200,
      horizontalOffset: 0,
      columnContent: [
        SizedBox(height: height(15)),
        AreaRangeSelector(
          onChanged: _handleAreaChanged,
          maxValue: 1000,
          divisions: 100,
        ),
        Row(
          children: [
            FilterWidget(
              label: "النوع",
              items: widget.buildingFilters?.type ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedType = selected;
                });
                print('Selected type: $selectedType');
              },
            ),
            SizedBox(width: width(10)),
            FilterWidget(
              label: "الماركة",
              items: widget.buildingFilters?.brand ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedBrand = selected;
                });
                print('Selected brand: $selectedBrand');
              },
            ),
          ],
        ),
        SizedBox(height: height(70)),
        MainButton(fun: _onSubmitFilters),
      ],
    );
  }
}
