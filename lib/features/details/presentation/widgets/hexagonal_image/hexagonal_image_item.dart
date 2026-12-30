import 'package:flutter/material.dart';
import 'package:flutter_polygon/flutter_polygon.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/hexagonal_image/vido_palyer.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';
import '../../../../../common/size.dart';

class HexagonItem extends StatelessWidget {
  final bool isStack;
  final int? stackCount;
  final PrimaryImage media;
  final List<PrimaryImage> allMedia;
  final int index;

  const HexagonItem({
    super.key,
    this.isStack = false,
    this.stackCount,
    required this.media,
    required this.allMedia,
    required this.index,
  });

  bool get isVideo => media.url.toLowerCase().endsWith('.mp4') ||
      media.url.toLowerCase().endsWith('.mov');

  void _showMediaDialog(BuildContext context, int startIndex) {
    int currentIndex = startIndex;
    final PageController pageController = PageController(initialPage: startIndex);

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: EdgeInsets.all(20),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: height(800),
                    width: width(600),
                    child: PageView.builder(
                      controller: pageController,
                      itemCount: allMedia.length,
                      onPageChanged: (index) => setState(() => currentIndex = index),
                      itemBuilder: (context, index) {
                        final item = allMedia[index];
                        final isItemVideo = item.url.toLowerCase().endsWith('.mp4') ||
                            item.url.toLowerCase().endsWith('.mov');

                        return isItemVideo
                            ?  VideoPlayerWidget(videoUrl: item.url)
                            : _buildImageViewer(item.url);
                      },
                    ),
                  ),
                  // Navigation arrows and close button...
                  Positioned.fill(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (currentIndex > 0)
                            IconButton(
                              icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 40),
                              onPressed: () => pageController.previousPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              ),
                            ),
                          if (currentIndex < allMedia.length - 1)
                            IconButton(
                              icon: Icon(Icons.arrow_forward_ios, color: Colors.white, size: 40),
                              onPressed: () => pageController.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: height(60),
                    right: 0,
                    child: Container(
                      height: height(50),
                      width: width(50),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Container(
                        margin: EdgeInsets.only(bottom: 10),
                        child: Center(
                          child: IconButton(
                            icon: Icon(Icons.close, color: Theme.of(context).colorScheme.shadow, size: 30),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: height(-50),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${currentIndex + 1}/${allMedia.length}',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }


  Widget _buildImageViewer(String url) {
    return InteractiveViewer(
      panEnabled: true,
      minScale: 1.0,
      maxScale: 4.0,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.contain,
          placeholder: (context, url) => Center(child: CircularProgressIndicator()),
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showMediaDialog(context, index),
      child: SizedBox(
        height: height(96),
        width: width(84),
        child: Stack(
          alignment: Alignment.center,
          children: [
            ClipPolygon(
              sides: 6,
              borderRadius: 10.0,
              rotate: 90.0,
              boxShadows: [
                PolygonBoxShadow(
                  color: Theme.of(context).shadowColor.withOpacity(0.8),
                  elevation: 5.0,
                ),
                PolygonBoxShadow(color: Colors.grey, elevation: 2.0),
              ],
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(2.4),
              child: ClipPolygon(
                sides: 6,
                borderRadius: 8.0,
                rotate: 90.0,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: media.url,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                    if (isVideo)
                      Center(
                        child: Icon(Icons.play_circle_fill,
                            size: 30,
                            color: Colors.white.withOpacity(0.8)),
                      ),
                  ],
                ),
              ),
            ),
            if (isStack && stackCount != null)
              ClipPolygon(
                sides: 6,
                borderRadius: 8.0,
                rotate: 90.0,
                child: Container(
                  color: Colors.black.withOpacity(0.35),
                  alignment: Alignment.center,
                  child: Text(
                    "+${stackCount}",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontWeight: FontWeight.w400,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

