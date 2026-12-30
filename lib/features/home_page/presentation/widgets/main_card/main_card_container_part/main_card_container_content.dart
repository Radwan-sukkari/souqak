import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/main_card_list_part.dart';

import '../main_card_container_see_all/main-card_container_see_all.dart';
import 'main_card_container_content_row.dart';

class MainCardContainerContent extends StatelessWidget {
  final bool isHomePage;
  final UrgentDiscount urgentDiscount;

  const MainCardContainerContent({
    super.key,
    required this.isHomePage,
    required this.urgentDiscount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MainCardContainerContentRow(
          isHomePage: isHomePage,
          urgentDiscount: urgentDiscount,
        ),
        Divider(
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.2),
          thickness: 1.4,
        ),
        MainCardListPart(
          car: urgentDiscount.car,
          estate: urgentDiscount.estate,
          electronic: urgentDiscount.mobileAndLaptop,
          farm: urgentDiscount.farm,
          school: urgentDiscount.school,
          building: urgentDiscount.building,
        ),
        SizedBox(height: height(4)),
    //    MainCardContainerSeeAll(urgentDiscount: urgentDiscount,),
      ],
    );
  }
}
