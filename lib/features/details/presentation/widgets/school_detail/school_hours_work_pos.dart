import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../../common/size.dart';

class SchoolHoursWorkPos extends StatelessWidget {
  final String workingHour;
  const SchoolHoursWorkPos({super.key, required this.workingHour});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: height(151),
      left: width(25),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
          child: Container(
            height: height(80),
            width: width(190),
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.outline,
                width: 0.5,
              ),
              color: Theme.of(
                context,
              ).colorScheme.outline.withOpacity(0.01), // 60% opacity black
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                child: Center(
                  child: Text(
                    workingHour,
                    softWrap: true,
                    maxLines: 3,
                    textAlign: TextAlign.justify,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Theme.of(context).colorScheme.shadow,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
