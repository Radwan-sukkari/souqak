import 'package:flutter/material.dart';

class TitleBeforeCardsHomePageWidget extends StatelessWidget {
  final String title;
  final bool isSeeAll;
  final VoidCallback? seeAllFun;

  const TitleBeforeCardsHomePageWidget({
    super.key,
    required this.title,
    this.isSeeAll = false,
    this.seeAllFun,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).shadowColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        if (isSeeAll && seeAllFun != null)
          InkWell(
            onTap: seeAllFun,
            child: Text(
              "عرض الكل",
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
      ],
    );
  }
}