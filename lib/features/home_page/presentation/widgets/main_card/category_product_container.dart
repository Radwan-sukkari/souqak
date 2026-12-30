import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ur_comfort_app/common/size.dart';

class CategoryProductContainer extends StatelessWidget {
  final String icon;
  const CategoryProductContainer({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height(25),
      width: width(25),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(10),
          bottomLeft: Radius.circular(5)
        )
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: SvgPicture.asset(icon,height: height(15),width: width(12),),
      )
    );
  }
}
