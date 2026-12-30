import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ur_comfort_app/common/size.dart';

import '../../../../../../generated/assets.dart';

class NewPriceForm extends StatelessWidget {
  const NewPriceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: height(45),
      right: width(-4),
      child: SvgPicture.asset(Assets.svgsTapeHomePage),
    );
  }
}

//
// class PriceTagClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     final path = Path();
//     path.moveTo(0, 0); // Top-left
//     path.lineTo(size.width, 0); // Top-right
//     path.lineTo(size.width, size.height - 10); // Bottom-right before notch
//     path.lineTo(size.width - 10, size.height); // Notch point
//     path.lineTo(0, size.height); // Bottom-left
//     path.close();
//     return path;
//   }
//
//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }
// ClipPath(
// clipper: PriceTagClipper(),
// child: Container(
// width: width(170),
// height: height(30),
// color: Theme.of(context).colorScheme.tertiaryContainer,
// padding: EdgeInsets.symmetric(horizontal: 16),
// child: Row(
// mainAxisSize: MainAxisSize.min,
// children: [
// Text(
// 'السعر الجديد',
// style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.onPrimary),
// ),
// SizedBox(width: 16),
//
// Text(
// '\$4,000',
// style: Theme.of(context).textTheme.titleLarge!.copyWith(
// color: Theme.of(context).colorScheme.onPrimary,
// fontWeight: FontWeight.w600,
// ),
// ),
// ],
// ),
// ),
// ),
