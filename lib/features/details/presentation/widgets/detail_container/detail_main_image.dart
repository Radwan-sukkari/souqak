import 'package:flutter/material.dart';
import 'package:ur_comfort_app/generated/assets.dart';

import '../../../../../common/size.dart';
import '../../../../home_page/presentation/widgets/main_card/main_card_primary_image/main_card_primary_image.dart';

class DetailMainImage extends StatelessWidget {
  final String url;
  const DetailMainImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return           Positioned(
      top: 0,
      right: 0,
      left: 0,
      child: SizedBox(
        height: height(230),
        child:
        MainCardPrimaryImage(url:url,)
      ),
    );

  }
}
