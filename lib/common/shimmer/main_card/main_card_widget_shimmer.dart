import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/shimmer/one_item_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

class MainCardWidgetShimmer extends StatelessWidget {
  const MainCardWidgetShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: OneItemShimmer(
          itemHeight: 220,
          itemWidth: 215,
          borderWidth: 2,
          radius: 8,
          child: Column(
            spacing: height(10),
            children: [
              OneItemShimmer(itemHeight: 120, itemWidth: 230,radius: 10,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width(10)),
                child: Row(
                  children: [
                    OneItemShimmer(
                      itemHeight: 33,
                      itemWidth: 33,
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
                          itemHeight: 13,
                          itemWidth: 70,
                          radius: 8,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 50,
                          radius: 8,
                        ),
                      ],
                    ),
                    SizedBox(width: width(15)),
                    Container(
                      margin: EdgeInsets.only(top: 5),
                      child: OneItemShimmer(
                        itemHeight: 13,
                        itemWidth: 60,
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
                      OneItemShimmer(itemHeight: 30, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
                        children: [
                          OneItemShimmer(itemHeight: 20, itemWidth: 20,radius: 20,),
                          SizedBox(width: 2,),
                          OneItemShimmer(itemHeight: 10, itemWidth: 35,radius: 20,),

                        ],
                      ),),
                      OneItemShimmer(itemHeight: 30, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
                        children: [
                          OneItemShimmer(itemHeight: 20, itemWidth: 20,radius: 20,),
                          SizedBox(width: 2,),
                          OneItemShimmer(itemHeight: 10, itemWidth: 35,radius: 20,),

                        ],
                      ),),
                      OneItemShimmer(itemHeight: 30, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
                        children: [
                          OneItemShimmer(itemHeight: 20, itemWidth: 20,radius: 20,),
                          SizedBox(width: 2,),
                          OneItemShimmer(itemHeight: 10, itemWidth: 35,radius: 20,),

                        ],
                      ),),
                      OneItemShimmer(itemHeight: 30, itemWidth: 70,borderWidth: 1.5,radius: 20,child: Row(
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
              OneItemShimmer(itemHeight: 41, itemWidth: 230),
            ],
          ),
        ),
      ),
    );
  }
}
