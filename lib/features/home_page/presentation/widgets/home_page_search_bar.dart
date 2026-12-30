import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/size.dart';
import '../../../../core/const/app_image.dart';
import '../../../filters/presentation/pages/filter_page.dart';
import '../../../search/presentation/pages/search_page.dart';

class HomePageSearchBar extends StatelessWidget {
  const HomePageSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(SearchPage.name);
      },
      child: Container(
        height: height(50),
        width: width(364),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceTint.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(46),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                context.pushNamed(FilterPage.name);
              },
              child: Container(
                height: height(42),
                width: width(42),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.primary,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppImages.filterIconSearchBar,
                    height: height(25),
                    width: width(25),
                  ),
                ),
              ),
            ),
            SizedBox(width: width(20)),
            Text(
              "قم بالبحث من هنا ....... ",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.tertiary,
                fontWeight: FontWeight.w400,
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(11.0),
              child: Icon(
                Icons.search,
                size: 24,
                color: Theme.of(context).colorScheme.shadow,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
