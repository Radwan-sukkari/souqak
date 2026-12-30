import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../size.dart';

class CompetitionShimmer extends StatelessWidget {
  const CompetitionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return                 SizedBox(
      height: height(147),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 2,
        separatorBuilder: (_, __) => SizedBox(width: width(10)),
        padding: EdgeInsets.symmetric(horizontal: width(12)),
        itemBuilder: (context, index) => Container(
          height: height(125),
          width: width(355),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
        ).animate(
          onPlay: (controller) => controller.repeat(reverse: true),
        ).shimmer(
          duration: const Duration(milliseconds: 1500),
          color: Colors.white,
        ),
      ));

  }
}
