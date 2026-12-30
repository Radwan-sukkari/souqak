import 'package:flutter/material.dart';

import '../../../../../../common/size.dart';

class NewPriceText extends StatelessWidget {
  final int discount;
  const NewPriceText({super.key, required this.discount});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: height(49),
      right: width(30),
      child: Text(
        " خصم     $discount%" ,
        style: Theme.of(context).textTheme.titleSmall!.copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
