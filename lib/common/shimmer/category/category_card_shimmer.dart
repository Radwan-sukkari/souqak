import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

import '../one_item_shimmer.dart';

class CategoryCardShimmer extends StatelessWidget {
  const CategoryCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Padding(
        padding: EdgeInsets.only(left: width(10)),
        child: OneItemShimmer(
          itemHeight: 75,
          itemWidth: 80,
          borderWidth: 2,
          radius: 12,
          child: Column(
            spacing: height(8),
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OneItemShimmer(
                itemHeight: 45,
                itemWidth: 45,
                radius: 50,
                borderWidth: 1,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: OneItemShimmer(itemHeight: 25, itemWidth: 25,radius: 30,),
                ),
              ),
              OneItemShimmer(itemHeight: 13, itemWidth: 60,radius: 30,)
            ],
          ),
        ),
      ),
    );
  }
}
