import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/size.dart';

class BackDetailButton extends StatelessWidget {
  const BackDetailButton({super.key});

  @override
  Widget build(BuildContext context) {
    return           Positioned(
      top: height(40),
      right: width(7),
      child:  GestureDetector (
        onTap: (){
          context.pop(context);
        },
        child: Container(
          height: height(40),
          width: width(40),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 7.0,
                spreadRadius: 0,
                offset: Offset(2, 5),
                color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.25),
              ),
            ],
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          child: Container(
              margin: EdgeInsets.only(left: 5),
              child: Icon(Icons.arrow_back_ios_new_rounded,size: 22,)),
        ),
      ),
    );

  }
}
