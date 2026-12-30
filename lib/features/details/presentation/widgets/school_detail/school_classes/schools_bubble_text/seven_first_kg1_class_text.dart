import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';
import '../../../../../../../generated/assets.dart';

class SevenFirstKg1ClassText extends StatelessWidget {
  final String text;
  final int id;

  const SevenFirstKg1ClassText({super.key, required this.text, required this.id});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: width(42),
      top: height(195),
      child: Transform.rotate(
        angle: 0.7,
        child: GestureDetector(
          onTap: (){
            context.pushNamed(ClassPage.name,queryParameters: {
              "id":id.toString(),
              "title":text

            });            print("first text is clicked ");
          },
          child: Text(
          text,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}