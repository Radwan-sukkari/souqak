import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import 'main_card_container_content.dart';

class MainCardContainerPart extends StatelessWidget {
  final bool isHomePage;
  final UrgentDiscount urgentDiscount;
  const MainCardContainerPart({super.key, required this.isHomePage, required this.urgentDiscount});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      left: 0,
      bottom:height(isHomePage?50:15),
      child: Container(
        height: height(140),
        width: width(223),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              spreadRadius: 0,
              offset: Offset(0, 1),
              color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.22),
            ),
          ],
          borderRadius: BorderRadius.circular(16),
        ),
        child: MainCardContainerContent(isHomePage: isHomePage, urgentDiscount: urgentDiscount,),
      ),
    );
  }
}
