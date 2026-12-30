import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:ur_comfort_app/common/size.dart';

class NameWithMarquee extends StatelessWidget {
  final String text;
  final double widthMarquee;
  final TextStyle? style;
  final double heightText;
  final int marqueeCondition;

  const NameWithMarquee({
    super.key,
    required this.text,
    this.widthMarquee = 200,
    this.heightText = 25,
    this.style,
    this.marqueeCondition=20,
  });

  @override
  Widget build(BuildContext context) {
    final defaultStyle = Theme.of(context).textTheme.titleLarge!.copyWith(
      color: Theme.of(context).colorScheme.shadow,
      fontWeight: FontWeight.w700,
    );

    final effectiveStyle = style ?? defaultStyle;

    return SizedBox(
      height: height(heightText),
      width: width(widthMarquee),
      child: text.length > marqueeCondition
          ? Marquee(
        text: text,
        style: effectiveStyle,
        scrollAxis: Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.start,
        blankSpace: 12.0,
        velocity: 15.0,
      )
          : Center(
            child: Text(
                    text,
                    style: effectiveStyle,
                  ),
          ),
    );
  }
}