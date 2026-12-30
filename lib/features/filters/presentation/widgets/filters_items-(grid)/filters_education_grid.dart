import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/animations/colum_animations.dart';
import 'package:ur_comfort_app/common/main_button.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/presentation/widgets/filter_widget.dart';
import '../../pages/filters_result_page.dart';
import '../address_filters_widget.dart';

class FiltersEducationGrid extends StatefulWidget {
  final List<String>? schoolFilters;

  const FiltersEducationGrid({super.key, required this.schoolFilters});

  @override
  State<FiltersEducationGrid> createState() => _FiltersEducationGridState();
}

class _FiltersEducationGridState extends State<FiltersEducationGrid> {
  TextEditingController address = TextEditingController();
  List selectedClasses = [];

  void _onSubmitFilters() {

    print("Filters to send: $selectedClasses");
    context.goNamed(
      FiltersResultPage.name,
      extra: {'schoolClasses': selectedClasses, 'type': "school", 'address': address.text},
    );
  }

  @override
  Widget build(BuildContext context) {
    return
      ColumnAnimations(duration: 400, curve: Curves.easeInCubic, columnContent: [Align(
        alignment: Alignment.topRight,
        child: Text(
          "المنطقة",
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
        SizedBox(height: height(7)),
        AddressFiltersWidget(controller: address),
        SizedBox(height: height(15),),
        SizedBox(
          width: width(double.infinity),
          child: FilterWidget(
            label: "اختر الصف",
            items: widget.schoolFilters ?? [],
            onChanged: (selected) {
              setState(() {
                selectedClasses = selected;
              });
              print('Selected area: $selectedClasses');
            },
          ),
        ),

        SizedBox(height: height(70)),
        MainButton(fun: _onSubmitFilters),], verticalOffset: 200, horizontalOffset: 0);
  }
}
