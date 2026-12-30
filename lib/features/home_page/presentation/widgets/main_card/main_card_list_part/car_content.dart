import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';

import '../../../../data/models/category_classes/car.dart';
import 'main_card_list_widget.dart';

class CarContent extends StatelessWidget {
  final Car car;

  const CarContent({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          if (car.model != null)
            MainCardListWidget(
              title: "الموديل: ${car.model}",
            ),
          SizedBox(width: width(8),),
          if (car.year != null)
            MainCardListWidget(
              title: "سنة الصنع: ${car.year}",
            ),

        ],
      ),
    );
  }
}
