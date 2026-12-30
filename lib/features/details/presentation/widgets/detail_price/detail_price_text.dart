import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // أضف هذه
import 'package:ur_comfort_app/common/name_with_marquee.dart';
import '../../../../../common/size.dart';

class DetailPriceText extends StatelessWidget {
  final int price;

  const DetailPriceText({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    final formattedPrice = NumberFormat("#,###", "en_US").format(price);

    return Positioned(
      top: height(200),
      left: width(45),
      child: NameWithMarquee(
        text: "$formattedPrice \$",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
          fontWeight: FontWeight.w600,
        ),
        widthMarquee: 50,
        marqueeCondition: 6,
      ),
    );
  }
}
