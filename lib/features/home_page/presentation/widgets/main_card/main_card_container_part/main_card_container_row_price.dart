import 'package:flutter/material.dart';

import '../../../../../../common/size.dart';

class MainCardContainerRowPrice extends StatelessWidget {
  const MainCardContainerRowPrice({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: height(6)),
      child: Text(
        "50000 \$",
        style: Theme.of(context).textTheme.titleLarge!.copyWith(
          color: Theme.of(context).colorScheme.secondary,
          fontWeight: FontWeight.w600,
         // fontSize: 19
        ),
      ),
    );
  }
}
