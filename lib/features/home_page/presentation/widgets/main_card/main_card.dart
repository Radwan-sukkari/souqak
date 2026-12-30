import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_primary_image/main_card_primary_image.dart';
import 'package:ur_comfort_app/generated/assets.dart';

import 'category_product_container.dart';
import 'main_card_container_part/main_card_container_part.dart';
import 'main_card_container_see_all/main_card_container_see_all.dart';
import 'new_price/new_price.dart';
import 'new_price/new_price_text.dart';

class MainCard extends StatelessWidget {
  final bool isHomePage;
  final UrgentDiscount urgentDiscount;

  const MainCard({
    super.key,
    required this.isHomePage,
    required this.urgentDiscount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          MainCardPrimaryImage(url: urgentDiscount.primaryImage?.url ?? Assets.imagesLogo),
          MainCardContainerPart(
            isHomePage: isHomePage,
            urgentDiscount: urgentDiscount,
          ),
          if (urgentDiscount.discount != null) NewPriceForm(),
          if (urgentDiscount.discount != null)
            NewPriceText(discount: urgentDiscount.discount ?? 0),
          CategoryProductContainer(
            icon:
                urgentDiscount.estate != null
                    ? Assets.categoryEstateIcon
                    : urgentDiscount.farm != null
                    ? Assets.categoryFrameIcon
                    : urgentDiscount.mobileAndLaptop != null
                    ? Assets.svgsMobileCard
                    : urgentDiscount.car != null
                    ? Assets.categoryCarSvg
                    : urgentDiscount.school != null
                    ? "assets/images/category/eduction_icon.svg"
                    : Assets.svgsB,
          ),
          MainCardContainerSeeAll(
            urgentDiscount: urgentDiscount,
            isHomePage: isHomePage,
          ),
        ],
      ),
    );
  }
}
