import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/name_with_marquee.dart';

import '../../../../../../common/size.dart';
import '../../../../data/models/category_classes/education.dart';
import '../../../../data/models/urgent_discount_model.dart';
import 'main_card_list_widget.dart';
import 'main_card_list_widget_content.dart';

class SchoolContent extends StatelessWidget {
  final School school;

  const SchoolContent({super.key, required this.school});

  @override
  Widget build(BuildContext context) {
    return       Padding(
      padding:  EdgeInsets.only(left: width(5)),
      child: Container(
        height: height(225),
        width: width(300),
        decoration: BoxDecoration(
          color:  Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              blurRadius: 0.2,
              spreadRadius: 0,
              offset: Offset(0.1, 0.1),
              color: Theme.of(context).colorScheme.shadow.withOpacity(0.22),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: NameWithMarquee(text: " اوقات الدوام : ${school.workingDuration}  ",  style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),),
        ),
      ),
    );

  }
}
