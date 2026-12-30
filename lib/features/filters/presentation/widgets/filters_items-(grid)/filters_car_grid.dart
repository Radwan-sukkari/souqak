import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/animations/colum_animations.dart';
import 'package:ur_comfort_app/common/main_button.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/filter_widget.dart';

import '../../pages/filters_result_page.dart';
import '../min_max.dart';

class FiltersCarGrid extends StatefulWidget {
  final CarFilters? carFilters;

  const FiltersCarGrid({super.key, required this.carFilters});

  @override
  State<FiltersCarGrid> createState() => _FiltersCarGridState();
}

class _FiltersCarGridState extends State<FiltersCarGrid> {
  double? selectedMin;
  double? selectedMax;

  List selectedYear = [];
  List selectedModel = [];

  void _onSubmitFilters() {
    List<List<String>> filters = [];

    for (var year in selectedYear) {
      filters.add(['year', year.toString()]);
    }

    for (var model in selectedModel) {
      filters.add(['model', model.toString()]);
    }

    print("Filters to send as List<List>: $filters");

    context.goNamed(
      FiltersResultPage.name,
      extra: {
        'filters': filters,
        'type': "car",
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
        SizedBox(height: height(10)),
        AreaRangeSelector(
          onChanged: _handleAreaChanged,
          maxValue: 40000,
          divisions: 80,
        ),
        SizedBox(height: height(10)),
        Row(
          children: [
            FilterWidget(
              label: "السنة",
              items: widget.carFilters?.year ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedYear = selected;
                });
                print('Selected year: $selectedYear');
              },
            ),
            SizedBox(width: width(10)),
            FilterWidget(
              label: "الموديل",
              items: widget.carFilters?.model ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedModel = selected;
                });
                print('Selected model: $selectedModel');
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
