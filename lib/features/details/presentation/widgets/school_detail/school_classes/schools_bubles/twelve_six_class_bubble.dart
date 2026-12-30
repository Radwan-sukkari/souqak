import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';
import '../../../../../../../generated/assets.dart';

class TwelveSixClassBubble extends StatelessWidget {
  final int id;
  final String title;

  const TwelveSixClassBubble({super.key, required this.id, required this.title});

  @override
  Widget build(BuildContext context) {
    return  Positioned(
      right: width(25),
      top: height(80),

      child: GestureDetector(
        onTap: () {
          context.pushNamed(ClassPage.name,queryParameters: {
            "id":id.toString(),
            "title":title

          });          print("six button is clicked");
        },
        child: SvgPicture.asset(Assets.svgsBuble6),
      ),
    );
  }
}
