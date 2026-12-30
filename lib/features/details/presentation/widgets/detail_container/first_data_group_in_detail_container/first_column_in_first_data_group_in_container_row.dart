import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../common/size.dart';
import '../../../../../../generated/assets.dart';

class FirstColumnInFirstDataGroupInContainerRow extends StatelessWidget {
  final UrgentDiscount urgentDiscount;
final String iconUrl;
  const FirstColumnInFirstDataGroupInContainerRow({
    super.key,
    required this.urgentDiscount, required this.iconUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              iconUrl,
              height: height(18),
              width: width(18),
            ),
            SizedBox(width: width(4)),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.55,
              child: Text(
                urgentDiscount.title ?? "بدون عنوان",
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.shadow,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: height(10)),
        if (urgentDiscount.school != null)
          Text(
            "📅   تأسيس المدرسة :  ${urgentDiscount.school?.foundingDate ?? "____"}",
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.shadow,
              fontWeight: FontWeight.w400,
            ),
          ),

        if (urgentDiscount.farm != null)
          Row(
            children: [
              SvgPicture.asset(
                Assets.svgsCategorySvg,
                height: height(12),
                width: width(12),
                colorFilter: ColorFilter.mode(Theme.of(context).primaryColor, BlendMode.srcIn),
              ),
              SizedBox(width: width(8)),
              Text(
                " مساحة  ${urgentDiscount.farm!.size.toString()} ",
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Theme.of(context).colorScheme.shadow,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        SizedBox(height: height(10)),
        SizedBox(
          width:
              MediaQuery.of(context).size.width *
              0.58, // 👈 يعطي عرض كافٍ للنص ليلتف
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(top: height(3)),
                child: SvgPicture.asset(
                  Assets.svgsLoacation,
                  height: height(12),
                  width: width(12),
                  colorFilter: ColorFilter.mode(Theme.of(context).primaryColor, BlendMode.srcIn),
                ),
              ),
              SizedBox(width: width(8)),
              Expanded(
                child: Text(
                  urgentDiscount.address ?? "لا يوجد عنوان متوفر",
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 4,
                  style: Theme.of(context).textTheme.labelSmall!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (urgentDiscount.discount != null) SizedBox(height: height(10)),
        if (urgentDiscount.discount != null)
          Row(
            children: [
              Icon(Icons.attach_money, color: Theme.of(context).primaryColor),
              SizedBox(width: width(2),),
              Text(
                "الخصم : ${urgentDiscount.discount.toString()}%",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.shadow,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
