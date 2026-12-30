import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';
import '../../../../../../../generated/assets.dart';

class EightSecondClassText extends StatelessWidget {
  final String text;
  final int id;
  const EightSecondClassText({super.key, required this.text, required this.id});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: width(137),
      bottom: height(35),
      child: InkWell(
        onTap: (){
          context.pushNamed(ClassPage.name,queryParameters: {
            "id":id.toString(),
            "title":text
          });
          print("second text is clicked");
        },
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
