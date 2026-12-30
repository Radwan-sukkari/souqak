import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';
import '../one_item_shimmer.dart';

class AdShimmer extends StatelessWidget {
  const AdShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final double itemWidthWithPadding = width(241 + 10);

    final scrollController = ScrollController(
      initialScrollOffset: itemWidthWithPadding, // Start from second item
    );

    return SizedBox(
      height: height(131),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: ListView.builder(
          controller: scrollController,
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          padding: EdgeInsets.symmetric(horizontal: width(12)),
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(right: width(index == 0 ? 0 : 10)),
              child: OneItemShimmer(
                radius: 12,
                itemHeight: height(131),
                itemWidth: width(241),
              ),
            );
          },
        ),
      ),
    );
  }
}
