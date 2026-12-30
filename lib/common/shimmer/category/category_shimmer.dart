import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';

import 'category_card_shimmer.dart';

class CategoryShimmerList extends StatelessWidget {
  const CategoryShimmerList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height(90),
      child: ListView.builder(
        itemCount: 10,
          scrollDirection: Axis.horizontal,
          physics: BouncingScrollPhysics(),
          itemBuilder: (context,index){
        return CategoryCardShimmer();
      }),
    );
  }
}
