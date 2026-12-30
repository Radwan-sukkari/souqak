import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/animations/colum_animations.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import '../../../../../common/main_button.dart';
import '../../../../../common/size.dart';
import '../../pages/filters_result_page.dart';
import '../address_filters_widget.dart';
import '../filter_widget.dart';
import '../min_max.dart';

class FiltersFarmGrid extends StatefulWidget {
  final FarmFilters farmFilters;

  const FiltersFarmGrid({super.key, required this.farmFilters});

  @override
  State<FiltersFarmGrid> createState() => _FiltersFarmGridState();
}

class _FiltersFarmGridState extends State<FiltersFarmGrid> {
  TextEditingController address = TextEditingController();

  double? selectedMin;
  double? selectedMax;

  List selectedSize = [];
  List selectedBathRooms = [];
  List selectedBedRoom = [];

  void _onSubmitFilters() {
    List<List<String>> filters = [];

    for (var item in selectedSize) {
      filters.add(['size', item.toString()]);
    }
    for (var item in selectedBathRooms) {
      filters.add(['bathrooms', item.toString()]);
    }
    for (var item in selectedBedRoom) {
      filters.add(['bedrooms', item.toString()]);
    }

    print("Filters to send as List<List>: $filters");

    context.goNamed(
      FiltersResultPage.name,
      extra: {
        'filters': filters,
        'type': "farm",
        'minPrice': selectedMin?.toInt(),
        'maxPrice': selectedMax?.toInt(),
        'address': address.text,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ColumnAnimations(
        duration: 400,
        curve: Curves.easeInCubic,
        columnContent: [
          Align(
            alignment: Alignment.topRight,
            child: Text(
              "المنطقة",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          SizedBox(height: height(7)),
          AddressFiltersWidget(controller: address),
          SizedBox(height: height(15)),
          AreaRangeSelector(
            onChanged: _handleAreaChanged,
            maxValue: 300,
            divisions: 10,
          ),
          Row(
            children: [
              FilterWidget(
                label: "عدد الحمامات",
                items: widget.farmFilters.bathrooms ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedBathRooms = selected;
                  });
                  print('Selected bathrooms: $selectedBathRooms');
                },
              ),
              SizedBox(width: width(10)),
              FilterWidget(
                label: "المساحة",
                items: widget.farmFilters.size ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedSize = selected;
                  });
                  print('Selected size: $selectedSize');
                },
              ),
            ],
          ),
          SizedBox(height: height(10)),
          SizedBox(
            width: width(double.infinity),
            child: FilterWidget(
              label: "عدد غرف النوم",
              items: widget.farmFilters.bedrooms ?? [],
              onChanged: (selected) {
                setState(() {
                  selectedBedRoom = selected;
                });
                print('Selected bedrooms: $selectedBedRoom');
              },
            ),
          ),
          SizedBox(height: height(70)),
          MainButton(fun: _onSubmitFilters),
        ],
        verticalOffset: 200,
        horizontalOffset: 0,
      ),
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
