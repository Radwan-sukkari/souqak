import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Add this import

import '../../../../../common/size.dart';
import '../../manager/image_display/display_image_bloc.dart';

class SmallImageWidget extends StatelessWidget {
  final String imagePath;
  final int index;
  final bool isSelected;
  final bool isVideo;

  const SmallImageWidget({
    super.key,
    required this.imagePath,
    required this.index,
    required this.isSelected,
    required this.isVideo,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<DisplayImageBloc>().add(
          ShowImageEvent(index: index, url: imagePath),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(left: width(10)),
        child: Stack(
          children: [
            Container(
              height: height(60),
              width: width(85),
              decoration: BoxDecoration(
                border: Border.all(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                  width: isSelected ? 2.5 : 1.2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height(2)),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: isVideo
                        ? null
                        : DecorationImage(
                      image: CachedNetworkImageProvider(imagePath), // Use CachedNetworkImageProvider
                      fit: BoxFit.contain,
                    ),
                  ),
                  child: isVideo
                      ? Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      size: 30,
                      color: Colors.black.withValues(alpha: 0.8),
                    ),
                  )
                      : null,
                ),
              ),
            ),
            if (isVideo)
              Positioned(
                top: 5,
                right: 5,
                child: Icon(
                  Icons.videocam,
                  size: 16,
                  color: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}