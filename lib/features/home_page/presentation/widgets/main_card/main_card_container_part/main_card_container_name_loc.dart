import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/name_with_marquee.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../common/size.dart';

class MainCardContainerNameLoc extends StatelessWidget {
  final bool isHomePage;
  final UrgentDiscount urgentDiscount;
  const MainCardContainerNameLoc({super.key, required this.isHomePage, required this.urgentDiscount});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: width(isHomePage?110:170),
          child: Text(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            " ${urgentDiscount.title??" "}",style: Theme.of(context).textTheme.titleSmall!.copyWith(
            color: Theme.of(context).colorScheme.shadow,
            fontWeight: FontWeight.w500,
          ),),
        ),


        SizedBox(height: height(5)),
      Text( maxLines: 1,
          overflow: TextOverflow.ellipsis,
        urgentDiscount.address??"الموقع غير متوفر",style: Theme.of(context).textTheme.bodySmall!.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
        fontWeight: FontWeight.w500,
        fontSize: 10,
      ),)
        // NameWithMarquee(text: urgentDiscount.address??"",style: Theme.of(context).textTheme.bodySmall!.copyWith(
        //     color: Theme.of(context).colorScheme.onSurface,
        //     fontWeight: FontWeight.w500,
        //     fontSize: 10,
        // ),widthMarquee: width(isHomePage?70:130),marqueeCondition: isHomePage?7:25,),

      ],
    );
  }
}
