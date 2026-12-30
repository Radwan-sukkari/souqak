import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../common/size.dart';
import '../../../../data/models/category_classes/estate.dart';
import 'main_card_list_widget.dart';

class EstateContent extends StatelessWidget {
  final Estate estate;
  const EstateContent({super.key, required this.estate});

  @override
  Widget build(BuildContext context) {
    return
      SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          estate.area!= null
              ? MainCardListWidget(title: "المساحة  ${estate.area.toString()} " ?? "")
              : SizedBox.shrink(),
          SizedBox(width: width(8),),

          estate.rooms != null
              ? MainCardListWidget(title: "عدد الغرف  ${estate.rooms.toString()} " ?? "")
              : SizedBox.shrink(),
          SizedBox(width: width(8),),

          estate.floor != null
              ? MainCardListWidget(title: "الطابق  ${estate.floor.toString()} " ?? "")
              : SizedBox.shrink(),
            estate.type != null
              ? MainCardListWidget(title: "النوع: ${estate.type}")
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
