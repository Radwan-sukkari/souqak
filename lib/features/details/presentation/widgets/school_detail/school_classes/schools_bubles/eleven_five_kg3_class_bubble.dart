import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../common/size.dart';
import '../../../../../../../generated/assets.dart';
import '../../../../pages/class_page.dart';

class ElevenFiveKg3ClassBubble extends StatelessWidget {
  final int id;
  final String title;
  const ElevenFiveKg3ClassBubble({super.key, required this.id, required this.title});

  @override
  Widget build(BuildContext context) {
    return   Positioned(
      left: width(120),
      top: height(50),

      child: GestureDetector(
        onTap: () {
          context.pushNamed(ClassPage.name,queryParameters: {
            "id":id.toString(),
            "title":title

          });
          print("fifth button is clicked");
        },
        child: SvgPicture.asset(Assets.svgsBuble5),
      ),
    );
  }
}
