import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../common/size.dart';
import '../../../../../generated/assets.dart';

class DetailPrice2 extends StatelessWidget {
  const DetailPrice2({super.key});

  @override
  Widget build(BuildContext context) {
    return           Positioned(
      top: height(172.5),
      left: width(37),
      child: SvgPicture.asset(Assets.svgsPrice2),
    );

  }
}
