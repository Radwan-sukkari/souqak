import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class ListViewAnimations extends StatelessWidget {
  final int itemCount;
  final Widget listViewBody;
  final int duration;
  final Curve curve;
  final Axis direction;
  const ListViewAnimations(
      {super.key,
      required this.itemCount,
      required this.listViewBody,
      required this.duration,
      required this.curve,
      required this.direction});

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: ListView.builder(
        scrollDirection: direction,
        padding: const EdgeInsets.all(0),
        itemCount: itemCount,
        itemBuilder: (BuildContext context, int index) {
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: Duration(seconds: duration),
            child: SlideAnimation(
              verticalOffset: 00,
              horizontalOffset: 200,
              curve: curve,
              child: FadeInAnimation(child: listViewBody),
            ),
          );
        },
      ),
    );
  }
}
