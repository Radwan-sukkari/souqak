import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ur_comfort_app/common/name_with_marquee.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';

class FilterCardRow extends StatelessWidget {
  final Category category;

  const FilterCardRow({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          margin: EdgeInsets.only(right: 5),
          height: height(33),
          width: width(20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage(category.imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(width: width(12)),
        Container(
          margin: EdgeInsets.only(top:category.title=="أجهزة وحواسيب"||category.title=="مواد بناء"?height(5):0),
          child: NameWithMarquee(
            text: category.title,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w500,
            ),
            widthMarquee: 40,
            marqueeCondition: 8,
          ),
        ),
      ],
    );
  }
}
