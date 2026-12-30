import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../common/size.dart';
import '../../../../pages/class_page.dart';

class ElevenFiveKg3ClassText extends StatelessWidget {
  final String text;
  final int id;

  const ElevenFiveKg3ClassText({super.key, required this.text, required this.id});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: width(147),
      top: height(77),
      child: Transform.rotate(
        angle: 0.3,
        child: GestureDetector(
          onTap: (){
            context.pushNamed(ClassPage.name,queryParameters: {
              "id":id.toString(),
              "title":text

            });
            print("fifth text is clicked");
          },
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
              fontSize: 10,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
