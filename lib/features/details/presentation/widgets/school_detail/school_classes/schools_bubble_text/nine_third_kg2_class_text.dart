import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';

class NineThirdKg2ClassText extends StatelessWidget {
  final String text;
  final int id;

  const NineThirdKg2ClassText({super.key, required this.text, required this.id});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: width(55),
      bottom: height(130),
      child: Transform.rotate(
        angle: 5.5,
        child: GestureDetector(
          onTap: (){
            context.pushNamed(ClassPage.name,queryParameters: {
              "id":id.toString(),
              "title":text

            });            print("third text is clicked");
          },
          child: Text(
        text,            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
