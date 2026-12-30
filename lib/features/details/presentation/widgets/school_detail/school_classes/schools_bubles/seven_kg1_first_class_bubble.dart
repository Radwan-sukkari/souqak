import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/class_page.dart';

import '../../../../../../../common/size.dart';
import '../../../../../../../generated/assets.dart';

class SevenKg1FirstClassBubble extends StatelessWidget {
  final int id;
  final String title;

  const SevenKg1FirstClassBubble({super.key, required this.id, required this.title});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: width(12),
      top: height(165),
      child: GestureDetector(
        onTap: () {
          context.pushNamed(ClassPage.name,queryParameters: {
            "id":id.toString(),
            "title":title

          });          print("first button is clicked");
        },
        child: SvgPicture.asset(Assets.svgsBuble1),
      ),
    );;
  }
}
