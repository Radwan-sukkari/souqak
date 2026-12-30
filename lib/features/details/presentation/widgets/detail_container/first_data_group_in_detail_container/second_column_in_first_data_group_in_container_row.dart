import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../common/size.dart';
import '../../../../../../generated/assets.dart';

class SecondColumnInFirstDataGroupInContainerRow extends StatelessWidget {
  final UrgentDiscount urgentDiscount;

  const SecondColumnInFirstDataGroupInContainerRow({
    super.key,
    required this.urgentDiscount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height(20)),
        Text(
          " رقم المنتج :  ${urgentDiscount.id ?? "غير متوفر"}",
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.w400,
            color: Theme.of(context).colorScheme.primary,
            fontSize: 13
          ),
        ),
        SizedBox(height: height(6)),
        Row(
          children: [
            SvgPicture.asset(Assets.svgsViewer),
            SizedBox(width: width(3)),

            Text(
              "${urgentDiscount.view ?? "غير متوفر"}",
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontWeight: FontWeight.w400,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
