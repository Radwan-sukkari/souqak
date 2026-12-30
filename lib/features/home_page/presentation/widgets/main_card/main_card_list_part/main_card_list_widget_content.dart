import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ur_comfort_app/common/name_with_marquee.dart';
import 'package:ur_comfort_app/common/size.dart';

class MainCardListWidgetContent extends StatelessWidget {
  final String title;

  const MainCardListWidgetContent({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width(6)),
      child: Row(
        children: [
          // SvgPicture.asset("assets/svgs/bed.svg", height: height(12),
          // width: (12),
          // color: Theme
          //     .of(context)
          //     .colorScheme
          //     .outline,),
          SizedBox(width: width(4)),
          NameWithMarquee(
            text: title,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
            marqueeCondition: 8,
            heightText: 14,
            widthMarquee: 50,
          ),
        ],
      ),
    );
  }
}
