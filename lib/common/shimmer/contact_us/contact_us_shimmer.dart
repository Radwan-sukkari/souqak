import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../one_item_shimmer.dart';

class ContactUsShimmer extends StatelessWidget {
  const ContactUsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child:Row(
          children: [
            OneItemShimmer(itemHeight: 50, itemWidth: 150, radius: 50,),
            const Spacer(),
            OneItemShimmer(itemHeight: 50, itemWidth: 150, radius: 50,),

          ],
        ));
  }
}
