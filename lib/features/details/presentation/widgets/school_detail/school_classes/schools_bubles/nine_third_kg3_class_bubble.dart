import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';
import '../../../../../../../generated/assets.dart';

class NineThirdKg2ClassBubble extends StatelessWidget {
  final int id;
  final String title;
  const NineThirdKg2ClassBubble({super.key, required this.id, required this.title});

  @override
  Widget build(BuildContext context) {
    return    Positioned(
      left: width(30),
      bottom: height(0),
      top: height(75),
      child: GestureDetector(
        onTap: () {
          context.pushNamed(ClassPage.name,queryParameters: {
            "id":id.toString(),
            "title":title

          });          print("third button is clicked");
        },
        child: SvgPicture.asset(Assets.svgsBuble3),
      ),
    );
  }
}
