import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../common/size.dart';
import '../../../../../../generated/assets.dart';

class SchoolBooks extends StatelessWidget {
  const SchoolBooks({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Container(
            margin: EdgeInsets.only(top: height(55)),
            child: SvgPicture.asset(
              Assets.svgsClasses,
              height: height(135),
              width: width(85),
            ),
          ),
        ),
      ],
    );
  }
}
