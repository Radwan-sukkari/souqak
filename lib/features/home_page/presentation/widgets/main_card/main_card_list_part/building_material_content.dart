import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_classes/buildings_material.dart';

import '../../../../../../common/size.dart';
import 'main_card_list_widget.dart';

class BuildingMaterialContent extends StatelessWidget {
  final Building building;
  const BuildingMaterialContent({super.key, required this.building});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          building.type != null
              ? MainCardListWidget(title: "النوع: ${building.type}")
              : SizedBox.shrink(),
          SizedBox(width: width(8),),

          building.brand != null
              ? MainCardListWidget(title: "الماركة: ${building.brand}")
              : SizedBox.shrink(),
          SizedBox(width: width(8),),

          building.options != null
              ? MainCardListWidget(title: "الخيارات: ${building.options}")
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
