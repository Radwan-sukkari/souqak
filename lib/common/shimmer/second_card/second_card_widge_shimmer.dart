import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../size.dart';
import '../one_item_shimmer.dart';

class SecondCardWidgetShimmer extends StatelessWidget {
  const SecondCardWidgetShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return       Padding(
      padding: const EdgeInsets.all(12),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: OneItemShimmer(
          itemHeight: 263,
          itemWidth: 350,
          borderWidth: 2,
          radius: 8,
          child: Column(
            spacing: height(5),
            children: [
              OneItemShimmer(itemHeight: 120, itemWidth: 350,radius: 10,),
              SizedBox(height: 5,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width(10)),
                child: Row(
                  children: [
                    OneItemShimmer(
                      itemHeight: 30,
                      itemWidth: 30,
                      radius: 40,
                      borderWidth: 1.5,
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: OneItemShimmer(
                          itemHeight: 20,
                          itemWidth: 20,
                          radius: 20,
                        ),
                      ),
                    ),
                    SizedBox(width: width(8)),
                    Column(
                      spacing: height(5),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        OneItemShimmer(
                          itemHeight: 11,
                          itemWidth: 120,
                          radius: 8,
                        ),
                        OneItemShimmer(
                          itemHeight: 11,
                          itemWidth: 80,
                          radius: 8,
                        ),
                      ],
                    ),
                    SizedBox(width: width(50)),
                    Container(
                      margin: EdgeInsets.only(top: 5),
                      child: OneItemShimmer(
                        itemHeight: 11,
                        itemWidth: 80,
                        radius: 8,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(thickness: 2,),
              Padding(
                padding: const EdgeInsets.only(right: 5,left: 5),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: width(8),
                    children: [
                      OneItemShimmer(itemHeight: 25, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
                        children: [
                          OneItemShimmer(itemHeight: 20, itemWidth: 20,radius: 20,),
                          SizedBox(width: 2,),
                          OneItemShimmer(itemHeight: 10, itemWidth: 35,radius: 20,),

                        ],
                      ),),
                      OneItemShimmer(itemHeight: 25, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
                        children: [
                          OneItemShimmer(itemHeight: 20, itemWidth: 20,radius: 20,),
                          SizedBox(width: 2,),
                          OneItemShimmer(itemHeight: 10, itemWidth: 35,radius: 20,),

                        ],
                      ),),
                      OneItemShimmer(itemHeight: 25, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
                        children: [
                          OneItemShimmer(itemHeight: 20, itemWidth: 20,radius: 20,),
                          SizedBox(width: 2,),
                          OneItemShimmer(itemHeight: 10, itemWidth: 35,radius: 20,),

                        ],
                      ),),
                      OneItemShimmer(itemHeight: 25, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
                        children: [
                          OneItemShimmer(itemHeight: 20, itemWidth: 20,radius: 20,),
                          SizedBox(width: 2,),
                          OneItemShimmer(itemHeight: 10, itemWidth: 35,radius: 20,),

                        ],
                      ),),

                    ],
                  ),
                ),
              ),
              SizedBox(height: 2,),
              OneItemShimmer(itemHeight: 28, itemWidth: 350),
            ],
          ),
        ),
      ),
    );

  }
}
