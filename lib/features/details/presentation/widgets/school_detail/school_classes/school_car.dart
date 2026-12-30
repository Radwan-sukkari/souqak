import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../common/size.dart';
import '../../../../../../generated/assets.dart';

class SchoolCar extends StatelessWidget {
  const SchoolCar({super.key});

  @override
  Widget build(BuildContext context) {
    return         Positioned(
      left: width(10),
      top: -height(46),
      child: SvgPicture.asset(
        Assets.svgsCar,
        height: height(46),
        width: width(78),
      ),
    );

  }
}
