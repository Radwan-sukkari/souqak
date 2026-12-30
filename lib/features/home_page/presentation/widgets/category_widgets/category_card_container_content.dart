import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ur_comfort_app/common/name_with_marquee.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';

import '../../../../../common/size.dart';

class CategoryCardContainerContent extends StatelessWidget {
  final Category category;

  const CategoryCardContainerContent({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: height(33),
          width: width(33),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).primaryColor,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              category.icon,
              height: height(17),
              width: width(17),
            ),
          ),
        ),
        SizedBox(height: height(8)),
        NameWithMarquee(
          text: category.title,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w500,
          ),
          widthMarquee: 50,
          marqueeCondition: 5,
          heightText: 20,
        ),
      ],
    );
  }
}
