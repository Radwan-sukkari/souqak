import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_container/dotted_section/dotted_section_content.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../common/size.dart';

class DottedSection extends StatelessWidget {
  final UrgentDiscount urgentDiscount;
  const DottedSection({super.key, required this.urgentDiscount});

  @override
  Widget build(BuildContext context) {
    return
      Padding(
      padding: const EdgeInsets.all(1.0),
      child:

      DottedBorder(
        padding: EdgeInsets.all(0),
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
        strokeWidth: 2.5,
        dashPattern: const [10, 6],
        borderType: BorderType.RRect,
        radius: const Radius.circular(8),
        child: SizedBox(
          height: height( urgentDiscount.school==null ?185:150),
          width: width(355),
          child: Container(
            height: height(double.infinity),
            width: width(double.infinity),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Theme.of(context).colorScheme.onPrimary,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 2),
                  blurRadius: 11,
                  color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.1),
                ),
              ],
            ),
            child: DottedSectionContent(urgentDiscount: urgentDiscount,),
          ),
        ),
      ),
    );
  }
}
