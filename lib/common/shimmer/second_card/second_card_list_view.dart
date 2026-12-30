import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/shimmer/second_card/second_card_widge_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

class SecondCardListViewShimmer extends StatelessWidget {
  const SecondCardListViewShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height(2000),
      child: ListView.builder(
        itemCount: 10,
          itemBuilder: (context, index) {
        return SecondCardWidgetShimmer();
      }),
    );
  }
}
