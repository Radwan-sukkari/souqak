import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../common/size.dart';
import '../../../../../generated/assets.dart';

class DetailPrice1 extends StatelessWidget {
  const DetailPrice1({super.key});

  @override
  Widget build(BuildContext context) {
    return          Positioned(
      top: height(165),
      left: width(25),
      child: SvgPicture.asset(Assets.svgsPrice1),
    );

  }
}
