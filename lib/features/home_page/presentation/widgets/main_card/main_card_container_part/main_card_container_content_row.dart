import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ur_comfort_app/common/name_with_marquee.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../generated/assets.dart';
import 'main_card_conatiner_row_icon.dart';
import 'main_card_container_name_loc.dart';
import 'main_card_container_row_price.dart';

class MainCardContainerContentRow extends StatelessWidget {
  final bool isHomePage;
  final UrgentDiscount urgentDiscount;

  const MainCardContainerContentRow({
    super.key,
    required this.isHomePage,
    required this.urgentDiscount,
  });

  @override
  Widget build(BuildContext context) {
    final price = urgentDiscount.price;
    final formattedPrice =
        price != null
            ? NumberFormat.simpleCurrency(locale: 'en_US ', name: 'USD', decimalDigits: 0).format(price)
            : "السعر غير متوفر";
    return Padding(
      padding: EdgeInsets.only(top: height(8), left: width(8), right: width(8)),
      child: SizedBox(
        height: height(56),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: width(40)),
              child: MainCardContainerRowIcon(
                url:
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
              ),
            ),
            SizedBox(width: width(4)),
            Expanded(
              child: MainCardContainerNameLoc(
                isHomePage: isHomePage,
                urgentDiscount: urgentDiscount,
              ),
            ),
            //   if (urgentDiscount.car != null)
            SizedBox(width: width(5)),
if(urgentDiscount.school==null)
            Padding(
              padding: EdgeInsets.only(top: height(12)),
              child: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                " $formattedPrice",
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                  fontWeight: FontWeight.w600,
                  fontSize: isHomePage ? 12 : 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
