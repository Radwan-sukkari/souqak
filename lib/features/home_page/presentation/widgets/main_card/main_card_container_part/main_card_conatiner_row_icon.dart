import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../common/size.dart';

class MainCardContainerRowIcon extends StatelessWidget {
  final String url;
  const MainCardContainerRowIcon({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return         Padding(
      padding:  EdgeInsets.only(top: height(3)),
      child: Container(
        height: height(31),
        width: width(31
        ),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.40),
            width: 1.1,
          ),
        ),
        child: Padding(
          padding:  EdgeInsets.all( url=="assets/svgs/car_card.svg"?0.0:5),
          child: SvgPicture.asset(
            url,
            height: height(25),
            width: width(25),
          ),
        ),
      ),
    );

  }
}
