import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/details_page.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/schools_detail_page.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../generated/assets.dart';

class MainCardContainerSeeAll extends StatelessWidget {
  final UrgentDiscount urgentDiscount;
  final bool isHomePage;

  const MainCardContainerSeeAll({
    super.key,
    required this.urgentDiscount,
    required this.isHomePage,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: height(isHomePage ? 23 : -10),
      left: 0,
      right: 0,
      child: GestureDetector(
        onTap: () {
          context.pushNamed(
            DetailsPage.name,
            queryParameters: {
              "slug": urgentDiscount.slug,
              "isSchool":
                  urgentDiscount.school != null
                      ? true.toString()
                      : false.toString(),
              "url":
              urgentDiscount.estate != null
                  ? Assets.svgsEstateCard
                  : urgentDiscount.farm != null
                  ? Assets.svgsEstateCard
                  : urgentDiscount.mobileAndLaptop != null
                  ? Assets.svgsMobileCard
                  : urgentDiscount.car != null
                  ? Assets.svgsCarCard
                  :urgentDiscount.school != null
                  ? Assets.svgsEdd
                  : Assets.svgsBg,
            },
          );
        },
        child: Container(
          height: height(39),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "رؤية المزيد",
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
                SizedBox(width: width(12)),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
