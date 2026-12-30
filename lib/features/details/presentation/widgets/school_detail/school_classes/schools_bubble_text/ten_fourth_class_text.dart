import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';

class TenFourthClassText extends StatelessWidget {
  final String text;
  final int id;

  const TenFourthClassText({super.key, required this.text, required this.id});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: width(70),
      bottom: height(210),
      top: height(103),
      child: GestureDetector(
                  onTap: () {
                    context.pushNamed(
                      ClassPage.name,
                      queryParameters: {"id": id.toString(), "title": text},
                    );
                    print(" fourth text is clicked");
                  },
       child: Text(
         text,
         style: Theme.of(context).textTheme.bodySmall!.copyWith(
           color: Theme.of(context).colorScheme.onPrimary,
         ),
       ),
                ),
    );
  }
}
