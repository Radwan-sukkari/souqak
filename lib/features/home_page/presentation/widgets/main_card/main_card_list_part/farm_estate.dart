import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/main_card_list_widget.dart';

import '../../../../data/models/category_classes/farm.dart';
import '../../../../data/models/urgent_discount_model.dart';

class FarmContent extends StatelessWidget {
  final Farm farm;
  const FarmContent({super.key, required this.farm});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          farm.size!=null?MainCardListWidget(title: "المساحة  ${farm.size.toString()} " ?? ""):SizedBox.shrink(),

          farm.bathrooms!=null?MainCardListWidget(title: "عدد الحمامات  ${farm.bathrooms.toString()} " ?? ""):SizedBox.shrink(),
          farm.bedrooms!=null?MainCardListWidget(title: "عدد الغرف  ${farm.bedrooms.toString()} " ?? ""):SizedBox.shrink(),

        ],
      ),
    );
  }
}
