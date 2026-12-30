import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

import '../one_item_shimmer.dart';

class FiltersShimmer extends StatelessWidget {
  const FiltersShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        spacing: height(10),
        children: [
          SizedBox(height: height(10)),
          Row(
            children: [
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),

            ],
          ),
          Row(
            children: [
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),

            ],
          ),
          Row(
            children: [
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),

            ],
          ),
          Row(
            children: [
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OneItemShimmer(
                itemHeight: 36,
                itemWidth: 158,
                radius: 8,
                borderWidth: 1.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      OneItemShimmer(itemHeight: 20, itemWidth: 100, radius: 4),
                      Spacer(),
                      OneItemShimmer(itemHeight: 15, itemWidth: 15, radius: 6),
                    ],
                  ),
                ),
              ),

            ],
          ),
          SizedBox(height: height(40),),
          OneItemShimmer(itemHeight: 40, itemWidth: 330,radius: 4,)

        ],
      ),
    );
  }
}
