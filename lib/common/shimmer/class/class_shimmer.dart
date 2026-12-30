import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/shimmer/one_item_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

class ClassShimmer extends StatelessWidget {
  const ClassShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: [
          OneItemShimmer(itemHeight: 350, itemWidth: 350, radius: 8),
          SizedBox(height: 10),
          SizedBox(
            height: height(85),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: OneItemShimmer(
                    itemHeight: 50,
                    itemWidth: 100,
                    radius: 8,
                  ),
                );
              },
            ),
          ),
          SizedBox(height: height(20)),
          Align(
            alignment: Alignment.topRight,
            child: OneItemShimmer(itemHeight: 20, itemWidth: 80, radius: 8),
          ),
          SizedBox(height: height(20)),

          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 178 / 68,
            ),
            itemCount: 10,
            itemBuilder: (context, index) {
              return OneItemShimmer(itemHeight: 68, itemWidth: 178,borderWidth: 2,radius: 8,child: Row(
                spacing: 5,
                children: [
                  OneItemShimmer(itemHeight: 60, itemWidth: 60,radius: 8,),
                  Column(
                    spacing: 5,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OneItemShimmer(itemHeight: 15, itemWidth: 80,radius: 8,),
                      OneItemShimmer(itemHeight: 15, itemWidth: 80,radius: 8,),
                    ],
                  ),
                ],
              ),);
            },
          ),
        ],
      ),
    );
  }
}
