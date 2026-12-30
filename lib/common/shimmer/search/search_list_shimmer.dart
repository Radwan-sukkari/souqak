import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/shimmer/search/search_widget_shimmer.dart';
import 'package:ur_comfort_app/common/size.dart';

class SearchListShimmer extends StatelessWidget {
  const SearchListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height(800),
      child: ListView.builder(
        itemCount: 10,
          itemBuilder: (context,index){
        return SearchWidgetShimmer();
      }),
    );
  }
}
