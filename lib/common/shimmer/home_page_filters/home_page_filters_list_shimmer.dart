import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';

import 'home_page_filters_card_shimmer.dart';

class HomePageFiltersListShimmer extends StatelessWidget {
  const HomePageFiltersListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: height(37),
      child: ListView.builder(
          itemCount: 10,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context,index){
            return HomePageFiltersCardShimmer();
          }),
    );
  }
}
