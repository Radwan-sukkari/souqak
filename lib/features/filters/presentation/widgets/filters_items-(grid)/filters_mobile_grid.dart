import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/main_button.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/filter_widget.dart';

import '../../pages/filters_result_page.dart';
import '../min_max.dart';

class FiltersMobileGrid extends StatefulWidget {
  final ElectronicFilters? electronicFilters;

  const FiltersMobileGrid({super.key, required this.electronicFilters});

  @override
  State<FiltersMobileGrid> createState() => _FiltersMobileGridState();
}

class _FiltersMobileGridState extends State<FiltersMobileGrid> {
  double? selectedMin;
  double? selectedMax;
  List selectedBrand = [];
  List selectedModel = [];
  List selectedYear = [];
  void _onSubmitFilters() {
    List<List<String>> filters = [];

    // إضافة براندات
    for (var brand in selectedBrand) {
      filters.add(['brand', brand.toString()]);
    }

    // إضافة موديلات
    for (var model in selectedModel) {
      filters.add(['model', model.toString()]);
    }

    // إضافة سنوات
    for (var year in selectedYear) {
      filters.add(['year', year.toString()]);
    }

    print("Filters to send as List<List>: $filters");

    context.goNamed(
      FiltersResultPage.name,
      extra: {
        'filters': filters, // ✅ صححناها لهون
        'type': "electronic",
        'minPrice': selectedMin?.toInt(),
        'maxPrice': selectedMax?.toInt(),
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: height(15)),
        AreaRangeSelector(
          onChanged: _handleAreaChanged,
          maxValue: 1000,
          divisions: 100,
        ),
        Row(
          children: [
            FilterWidget(
              label: "الماركة",
              items: widget.electronicFilters!.brand ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedBrand = selected;
                });
                print('Selected rooms: $selectedBrand');
              },
            ),
            SizedBox(width: width(10)),
            FilterWidget(
              label: "الموديل",
              items: widget.electronicFilters!.model ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedModel = selected;
                });
                print('Selected rooms: $selectedModel');
              },
            ),
          ],
        ),
        SizedBox(height: height(10)),
        Row(
          children: [
            FilterWidget(
              label: "سنة الاصدار",
              items: widget.electronicFilters!.year ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedYear = selected;
                });
                print(
                  'Selected rooms: $selectedYear'
                  ,
                );
              },
            ),
          ],
        ),
        SizedBox(height: height(70)),
        MainButton(fun: _onSubmitFilters),
      ],
    );
  }

  void _handleAreaChanged(RangeValues values) {
    setState(() {
      selectedMin = values.start;
      selectedMax = values.end;
    });

    print('Min: $selectedMin, Max: $selectedMax');
  }
}
