import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/shimmer/one_item_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

class SearchWidgetShimmer extends StatelessWidget {
  const SearchWidgetShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: width(13)),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: OneItemShimmer(
          itemHeight: 123,
          itemWidth: 360,
          borderWidth: 1.8,
          radius: 8,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                OneItemShimmer(itemHeight: 110, itemWidth:100,radius: 8, ),
                SizedBox(width: width(8),),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height(10),),
                    OneItemShimmer(itemHeight: 20, itemWidth: 160,radius: 8,),
                    SizedBox(height: height(8),),
                    OneItemShimmer(itemHeight: 20, itemWidth: 140,radius: 8,),
                    SizedBox(height: height(8),),
                    OneItemShimmer(itemHeight: 20, itemWidth: 100,radius: 8,),

                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
