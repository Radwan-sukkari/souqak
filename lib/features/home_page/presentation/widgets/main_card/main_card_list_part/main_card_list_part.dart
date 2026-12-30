import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_classes/buildings_material.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/building_material_content.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/car_content.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/school_content.dart';

import '../../../../data/models/category_classes/car.dart';
import '../../../../data/models/category_classes/education.dart';
import '../../../../data/models/category_classes/estate.dart';
import '../../../../data/models/category_classes/farm.dart';
import '../../../../data/models/category_classes/mobile_lap.dart';
import 'electronic_content.dart';
import 'estate_content.dart';
import 'farm_estate.dart';

class MainCardListPart extends StatelessWidget {
  final Car? car;
  final Farm? farm;
  final MobileAndLaptop? electronic;
  final Estate? estate;
  final School? school;
  final Building? building;

  const MainCardListPart({
    super.key,
    this.car,
    this.farm,
    this.electronic,
    this.estate,
    this.school,
    this.building,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(6),
      child: SizedBox(
        height: height(30),
        child:
            car != null
                ? CarContent(car: car!)
                : farm != null
                ? FarmContent(farm: farm!)
                : electronic != null
                ? ElectronicContent(electronic: electronic!)
                : estate != null
                ? EstateContent(estate: estate!)
                : school != null
                ? SchoolContent(school: school!)
                : building != null
                ? BuildingMaterialContent(building: building!)
                : Container(),
      ),
    );
  }
}

// ListView.builder(
//   scrollDirection: Axis.horizontal,
//   itemCount: 5,
//   itemBuilder: (context, index) {
//     return MainCardListWidget();
//   },
// ),
