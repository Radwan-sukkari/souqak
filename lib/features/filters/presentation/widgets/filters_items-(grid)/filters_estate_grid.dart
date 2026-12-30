import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/animations/colum_animations.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/filter_widget.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/min_max.dart';
import '../../../../../common/main_button.dart';
import '../../pages/filters_result_page.dart';
import '../address_filters_widget.dart';

class FiltersEstateGrid extends StatefulWidget {
  final EstateFilters? estateFilters;

  const FiltersEstateGrid({super.key, required this.estateFilters});

  @override
  State<FiltersEstateGrid> createState() => _FiltersEstateGridState();
}

class _FiltersEstateGridState extends State<FiltersEstateGrid> {
  final TextEditingController address = TextEditingController();

  double? selectedMin;
  double? selectedMax;

  List selectedRooms = [];
  List selectedArea = [];
  List selectedFloor = [];
  List selectedFloorsNumber = [];
  List selectedIsFurnished = [];
  List selectedType=[];

  void _onSubmitFilters() {
    List<List<String>> filters = [];

    for (var item in selectedRooms) {
      filters.add(['rooms', item.toString()]);
    }
    for (var item in selectedArea) {
      filters.add(['area', item.toString()]);
    }
    for (var item in selectedFloor) {
      filters.add(['floor', item.toString()]);
    }
    for (var item in selectedFloorsNumber) {
      filters.add(['floorsNumber', item.toString()]);
    }
    for (var item in selectedIsFurnished) {
      filters.add(['isFurnished', item.toString()]);
    }
    for (var item in selectedType) {
      filters.add(['type', item.toString()]);
    }
    print("Filters to send as List<List>: $filters");

    context.goNamed(
      FiltersResultPage.name,
      extra: {
        'filters': filters,
        'type': "estate",
        'minPrice': selectedMin?.toInt(),
        'maxPrice': selectedMax?.toInt(),
        'address': address.text,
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
    return SingleChildScrollView(
      child: ColumnAnimations(
        duration: 400,
        curve: Curves.easeInCubic,
        verticalOffset: 200,
        horizontalOffset: 0,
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
            maxValue: 1000000,
            divisions: 100,
          ),
          Row(
            children: [
              FilterWidget(
                label: "عدد الغرف",
                items: widget.estateFilters!.rooms ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedRooms = selected;
                  });
                  print('Selected rooms: $selectedRooms');
                },
              ),
              SizedBox(width: width(10)),
              FilterWidget(
                label: "المساحة",
                items: widget.estateFilters!.area ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedArea = selected;
                  });
                  print('Selected area: $selectedArea');
                },
              ),
            ],
          ),
          SizedBox(height: height(10)),
          Row(
            children: [
              FilterWidget(
                label: "الطابق",
                items: widget.estateFilters!.floor ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedFloor = selected;
                  });
                  print('Selected floor: $selectedFloor');
                },
              ),
              SizedBox(width: width(10)),
              FilterWidget(
                label: "عدد طوابق المبنى",
                items: widget.estateFilters!.floorsNumber ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedFloorsNumber = selected;
                  });
                  print('Selected floors number: $selectedFloorsNumber');
                },
              ),
            ],
          ),
          SizedBox(height: height(10)),
          Row(
            children: [
              FilterWidget(
                label: "مفروش",
                items: widget.estateFilters!.isFurnished ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedIsFurnished = selected;
                  });
                  print('Selected isFurnished: $selectedIsFurnished');
                },
              ),
              SizedBox(width: width(10),),

              FilterWidget(
                label: "النوع",
                items: widget.estateFilters!.type ?? [],
                onChanged: (selected) {
                  setState(() {
                    selectedType = selected;
                  });
                  print('Selected type: $selectedIsFurnished');
                },
              ),
            ],
          ),
          SizedBox(height: height(70)),
          MainButton(fun: _onSubmitFilters),
        ],
      ),
    );
  }
}
