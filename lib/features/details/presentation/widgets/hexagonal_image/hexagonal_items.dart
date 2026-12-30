import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import '../../../../../common/size.dart';
import '../../../data/models/detail_model.dart';
import 'hexagonal_image_item.dart';

class HexagonalItems extends StatelessWidget {
  final UrgentDiscount urgentDiscount;

  const HexagonalItems({super.key, required this.urgentDiscount});

  @override
  Widget build(BuildContext context) {
    final media = urgentDiscount.media ?? [];
    if (media.isEmpty) return SizedBox();

    getMedia(int index, {int? fallback}) {
      if (index < media.length) return media[index];
      return media[fallback ?? 0]; // fallback إلى الأولى إذا لم يُحدد
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: NeverScrollableScrollPhysics(),
      child: Row(
        children: [
          SizedBox(width: width(8)),

          /// 1 & 2
          Column(
            children: [
              Transform.translate(
                offset: Offset(-width(40), height(8)),
                child: HexagonItem(
                  media: getMedia(0),
                  allMedia: media,
                  index: 0,
                ),
              ),
              Transform.translate(
                offset: Offset(-width(40), -height(8)),
                child: HexagonItem(
                  media: getMedia(1),
                  allMedia: media,
                  index: 1,
                ),
              ),
            ],
          ),

          /// 3
          Transform.translate(
            offset: Offset(-width(25), -height(8)),
            child: HexagonItem(
              media: getMedia(2),
              allMedia: media,
              index: 2,
              isStack: true,
              stackCount: media.length<=5 ? 0 : media.length - 5,
            ),
          ),

          /// 4 & 5
          Column(
            children: [
              Transform.translate(
                offset: Offset(-width(10), -height(0)),
                child: HexagonItem(
                  media:
                      media.length >= 4
                          ? getMedia(3)
                          : media.length == 3
                          ? getMedia(0)
                          : getMedia(1, fallback: 0),
                  allMedia: media,
                  index:
                      media.length >= 4
                          ? 3
                          : media.length == 3
                          ? 0
                          : 1,
                ),
              ),
              Transform.translate(
                offset: Offset(-width(10), -height(15)),
                child: HexagonItem(
                  media:
                      media.length >= 5
                          ? getMedia(4)
                          : media.length == 4
                          ? getMedia(0)
                          : media.length == 3
                          ? getMedia(2)
                          : getMedia(0),
                  allMedia: media,
                  index:
                      media.length >= 5
                          ? 4
                          : media.length == 4
                          ? 0
                          : media.length == 3
                          ? 2
                          : 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
