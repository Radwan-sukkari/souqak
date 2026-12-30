import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ur_comfort_app/common/shimmer/one_item_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

import 'hexagon_item_shimmer.dart';

class DetailShimmer extends StatelessWidget {
  final bool isSchool;

  const DetailShimmer({super.key, required this.isSchool});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Column(
          children: [
            OneItemShimmer(itemHeight: 193, itemWidth: double.infinity),
            SizedBox(height: height(20)),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Column(
                    spacing: height(10),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          OneItemShimmer(
                            itemHeight: 20,
                            itemWidth: 20,
                            radius: 20,
                          ),
                          SizedBox(width: width(10)),
                          OneItemShimmer(
                            itemHeight: 17,
                            itemWidth: 180,
                            radius: 15,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          OneItemShimmer(
                            itemHeight: 20,
                            itemWidth: 20,
                            radius: 20,
                          ),
                          SizedBox(width: width(10)),
                          OneItemShimmer(
                            itemHeight: 17,
                            itemWidth: 150,
                            radius: 15,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          OneItemShimmer(
                            itemHeight: 20,
                            itemWidth: 20,
                            radius: 20,
                          ),
                          SizedBox(width: width(10)),
                          OneItemShimmer(
                            itemHeight: 17,
                            itemWidth: 120,
                            radius: 15,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Column(
                    spacing: height(5),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height(2)),
                      Row(
                        children: [
                          OneItemShimmer(
                            itemHeight: 20,
                            itemWidth: 20,
                            radius: 20,
                          ),
                          SizedBox(width: width(5)),
                          OneItemShimmer(
                            itemHeight: 17,
                            itemWidth: 30,
                            radius: 15,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          OneItemShimmer(
                            itemHeight: 20,
                            itemWidth: 20,
                            radius: 20,
                          ),
                          SizedBox(width: width(5)),
                          OneItemShimmer(
                            itemHeight: 17,
                            itemWidth: 30,
                            radius: 15,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: height(10)),
            Padding(
              padding: const EdgeInsets.all(1.0),
              child: DottedBorder(
                padding: EdgeInsets.all(0),
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
                strokeWidth: 2.8,
                dashPattern: const [10, 6],
                borderType: BorderType.RRect,
                radius: const Radius.circular(8),
                child: SizedBox(
                  height: height(195),
                  width: width(355),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 50,
                          radius: 4,
                        ),
                        SizedBox(height: height(5)),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 340,
                          radius: 4,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 340,
                          radius: 4,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 340,
                          radius: 4,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 340,
                          radius: 4,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 340,
                          radius: 4,
                        ),
                        Divider(thickness: 2),
                        Padding(
                          padding: const EdgeInsets.only(right: 5, left: 5),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              spacing: width(8),
                              children: [
                                OneItemShimmer(
                                  itemHeight: 30,
                                  itemWidth: 70,
                                  borderWidth: 1.5,
                                  radius: 20,
                                  child: Row(
                                    children: [
                                      OneItemShimmer(
                                        itemHeight: 20,
                                        itemWidth: 20,
                                        radius: 20,
                                      ),
                                      SizedBox(width: 2),
                                      OneItemShimmer(
                                        itemHeight: 10,
                                        itemWidth: 35,
                                        radius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                OneItemShimmer(
                                  itemHeight: 30,
                                  itemWidth: 70,
                                  borderWidth: 1.5,
                                  radius: 20,
                                  child: Row(
                                    children: [
                                      OneItemShimmer(
                                        itemHeight: 20,
                                        itemWidth: 20,
                                        radius: 20,
                                      ),
                                      SizedBox(width: 2),
                                      OneItemShimmer(
                                        itemHeight: 10,
                                        itemWidth: 35,
                                        radius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                OneItemShimmer(
                                  itemHeight: 30,
                                  itemWidth: 70,
                                  borderWidth: 1.5,
                                  radius: 20,
                                  child: Row(
                                    children: [
                                      OneItemShimmer(
                                        itemHeight: 20,
                                        itemWidth: 20,
                                        radius: 20,
                                      ),
                                      SizedBox(width: 2),
                                      OneItemShimmer(
                                        itemHeight: 10,
                                        itemWidth: 35,
                                        radius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                OneItemShimmer(
                                  itemHeight: 30,
                                  itemWidth: 70,
                                  borderWidth: 1.5,
                                  radius: 20,
                                  child: Row(
                                    children: [
                                      OneItemShimmer(
                                        itemHeight: 20,
                                        itemWidth: 20,
                                        radius: 20,
                                      ),
                                      SizedBox(width: 2),
                                      OneItemShimmer(
                                        itemHeight: 10,
                                        itemWidth: 35,
                                        radius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                OneItemShimmer(
                                  itemHeight: 30,
                                  itemWidth: 70,
                                  borderWidth: 1.5,
                                  radius: 20,
                                  child: Row(
                                    children: [
                                      OneItemShimmer(
                                        itemHeight: 20,
                                        itemWidth: 20,
                                        radius: 20,
                                      ),
                                      SizedBox(width: 2),
                                      OneItemShimmer(
                                        itemHeight: 10,
                                        itemWidth: 35,
                                        radius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                OneItemShimmer(
                                  itemHeight: 30,
                                  itemWidth: 70,
                                  borderWidth: 1.5,
                                  radius: 20,
                                  child: Row(
                                    children: [
                                      OneItemShimmer(
                                        itemHeight: 20,
                                        itemWidth: 20,
                                        radius: 20,
                                      ),
                                      SizedBox(width: 2),
                                      OneItemShimmer(
                                        itemHeight: 10,
                                        itemWidth: 35,
                                        radius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: height(10)),
        
            if (isSchool)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Divider(thickness: 2),
              ),
            if (isSchool)
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(
                    right: 20,
                    bottom: 10,
                    top: 10,
                  ),
                  child: OneItemShimmer(
                    itemHeight: 13,
                    itemWidth: 70,
                    radius: 8,
                  ),
                ),
              ),
            if (isSchool)
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    OneItemShimmer(itemHeight: 140, itemWidth: 111, radius: 8),
                    SizedBox(width: width(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: height(10),
                      children: [
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 100,
                          radius: 8,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 210,
                          radius: 8,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 210,
                          radius: 8,
                        ),
                        OneItemShimmer(
                          itemHeight: 13,
                          itemWidth: 210,
                          radius: 8,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            if (isSchool)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Divider(thickness: 2),
              ),
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 20, bottom: 10, top: 10),
                child: OneItemShimmer(itemHeight: 20, itemWidth: 70, radius: 8),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: NeverScrollableScrollPhysics(),
              child: Row(
                children: [
                  SizedBox(width: width(8)),
                  /// 1 & 2
                  Column(
                    children: [
                      Transform.translate(
                        offset: Offset(-width(10), height(8)),
                        child: HexagonItemShimmer(),
                      ),
                      Transform.translate(
                        offset: Offset(-width(10), -height(8)),
                        child: HexagonItemShimmer(),
                      ),
                    ],
                  ),
        
                  /// 3
                  Transform.translate(
                    offset: Offset(width(5), -height(8)),
                    child: HexagonItemShimmer(),
                  ),
        
                  /// 4 & 5
                  Column(
                    children: [
                      Transform.translate(
                        offset: Offset(width(20), -height(0)),
                        child: HexagonItemShimmer(),
                      ),
                      Transform.translate(
                        offset: Offset(width(20), -height(15)),
                        child: HexagonItemShimmer(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
