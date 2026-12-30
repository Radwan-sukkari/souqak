import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // لو كنت تستخدم SVG أضفه
import '../../../../../../common/size.dart';
import '../../../../../../generated/assets.dart';

class MainCardPrimaryImage extends StatelessWidget {
  final String url;
  const MainCardPrimaryImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final isAsset = url == Assets.imagesLogo; // تأكد من اسم الثابت الصحيح

    return Container(
      decoration: BoxDecoration(
        border:  url==Assets.imagesLogo?Border.all(width: 1.5,color: Theme.of(context).colorScheme.primary):null,
            borderRadius: url==Assets.imagesLogo?BorderRadius.circular(10):null
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        child: isAsset
            ? Image.asset(
          url,
          width: double.infinity,

          height: height(120),
          fit: BoxFit.contain,
        )
            : CachedNetworkImage(
          imageUrl: url,
          width: double.infinity,
          height: height(130),
          fit: BoxFit.cover,
          placeholder: (context, url) =>
              Container(
            color: Colors.grey[300],
          ),
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),
      ),
    );
  }
}
