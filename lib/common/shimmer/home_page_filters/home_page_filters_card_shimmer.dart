import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/shimmer/one_item_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

class HomePageFiltersCardShimmer extends StatelessWidget {
  const HomePageFiltersCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: OneItemShimmer(
          itemHeight: 35,
          itemWidth: 100,
          radius: 30,
          borderWidth: 1.5,
          child: Row(
            spacing: width(12),
            children: [
              OneItemShimmer(itemHeight: 33, itemWidth: 33, radius: 20),
              OneItemShimmer(itemHeight: 12, itemWidth: 40,radius: 20,)
            ],
          ),
        ),
      ),
    );
  }
}
