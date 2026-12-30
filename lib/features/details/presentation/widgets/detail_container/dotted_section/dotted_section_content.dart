import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_container/dotted_section/dotted_detal_scrollable.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../home_page/presentation/widgets/main_card/main_card_list_part/main_card_list_part.dart';

class DottedSectionContent extends StatelessWidget {
  final UrgentDiscount urgentDiscount;
  const DottedSectionContent({super.key, required this.urgentDiscount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(right:width(12),left: width(12),top: height(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "تفاصيل ",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              color: Theme.of(context).colorScheme.shadow,
            ),
          ),
          const SizedBox(height: 10),
          DottedDetailScrollable(title: urgentDiscount.description??"لايوجد شرح",),
          if(urgentDiscount.school==null)
          Divider(
            color: Theme.of(context).colorScheme.outlineVariant,
            thickness: 1.3,
          ),
          if(urgentDiscount.school==null)

            MainCardListPart(
            car: urgentDiscount.car,
            estate: urgentDiscount.estate,
            electronic: urgentDiscount.mobileAndLaptop,
            farm: urgentDiscount.farm,
              building: urgentDiscount.building,
          ),
        ],
      ),
    );
  }
}
