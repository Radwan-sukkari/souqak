import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/shimmer/main_card/main_card_widget_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

class MainCardListShimmer extends StatelessWidget {
  const MainCardListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height(287),
      child: ListView.builder(
        itemCount: 10,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context,index){
        return MainCardWidgetShimmer();
      }),
    );
  }
}
