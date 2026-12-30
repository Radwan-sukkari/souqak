import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';
import '../../../../../../../generated/assets.dart';

class TenFourthClassBubble extends StatelessWidget {
  final int id;
  final String title;

  const TenFourthClassBubble({super.key, required this.id, required this.title});

  @override
  Widget build(BuildContext context) {
    return     Positioned(
      left: width(40),
      top: height(80),
      child: GestureDetector(
        onTap: () {
          context.pushNamed(ClassPage.name,queryParameters: {
            "id":id.toString(),
            "title":title

          });          print("fourth button is clicked");
        },
        child: SvgPicture.asset(Assets.svgsBuble4),
      ),
    );
  }
}
