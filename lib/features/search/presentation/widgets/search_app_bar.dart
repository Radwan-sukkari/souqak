import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/search/presentation/pages/search_page.dart';

import '../../../../common/size.dart';
import '../../../../core/const/app_image.dart';

class SearchAppBar extends StatelessWidget {
  final Function(String)? onChanged;
  final TextEditingController controller;

  const SearchAppBar({super.key, this.onChanged, required this.controller});

  @override
  Widget build(BuildContext context) {
    return
      Container(
      height: height(50),
      width: width(364),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceTint.withOpacity(0.35),
        borderRadius: BorderRadius.circular(46),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: width(20)),
          Expanded(
            child: TextFormField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "قم بالبحث من هنا ....... ",
                hintStyle: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.tertiary,
                  fontWeight: FontWeight.w400,
                ),
              ),
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.tertiary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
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
    );
  }
}
