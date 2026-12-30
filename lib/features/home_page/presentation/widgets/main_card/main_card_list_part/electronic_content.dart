import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/main_card_list_widget.dart';

import '../../../../../../common/size.dart';
import '../../../../data/models/category_classes/mobile_lap.dart';

class ElectronicContent extends StatelessWidget {
  final MobileAndLaptop electronic;

  const ElectronicContent({super.key, required this.electronic});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          if (electronic.year != null)
            MainCardListWidget(
              title: "سنة الصنع: ${electronic.year}",
            ),
          SizedBox(width: width(8),),

          if (electronic.model != null)
            MainCardListWidget(
              title: "الموديل: ${electronic.model}",
            ),
          SizedBox(width: width(8),),

          if (electronic.brand != null)
            MainCardListWidget(
              title: "الماركة: ${electronic.brand}",
            ),
        ],
      ),
    );
  }
}
