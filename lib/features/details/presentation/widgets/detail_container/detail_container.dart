import 'package:flutter/material.dart';
import '../../../../../common/size.dart';

class DetailContainerBackGround extends StatelessWidget {
  const DetailContainerBackGround({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: height(210),
      bottom: 0,
      left: 0,
      right: 0,
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        child: Container(color: Colors.white),
      ),
    );
  }
}
