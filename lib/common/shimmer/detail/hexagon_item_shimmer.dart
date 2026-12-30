import 'package:flutter/material.dart';
import 'package:flutter_polygon/flutter_polygon.dart';
import '../../../../../common/size.dart';

class HexagonItemShimmer extends StatelessWidget {
  const HexagonItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height(96),
      width: width(84),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer hexagon shadow
          ClipPolygon(
            sides: 6,
            borderRadius: 10.0,
            rotate: 90.0,
            boxShadows: [
              PolygonBoxShadow(
                color: Theme.of(context).shadowColor.withValues(alpha: 0.8),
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
          // Inner grey hexagon
          Padding(
            padding: EdgeInsets.all(2.4),
            child: ClipPolygon(
              sides: 6,
              borderRadius: 8.0,
              rotate: 90.0,
              child: Container(
                color: Colors.grey.shade300,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
