import 'package:flutter/material.dart';

import '../../../../../../common/size.dart';

class DottedDetailScrollable extends StatefulWidget {
  final String title;
  const DottedDetailScrollable({super.key, required this.title});

  @override
  State<DottedDetailScrollable> createState() => _DottedDetailScrollableState();
}

class _DottedDetailScrollableState extends State<DottedDetailScrollable> {
  double _scrollPercent = 0.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const double containerHeight = 72;
        const double greenLineMaxHeight = containerHeight;
        return SizedBox(
          height: containerHeight,
          child: Stack(
            children: [
              Positioned.fill(
                child: NotificationListener<ScrollNotification>(
                  onNotification: (scrollNotification) {
                    if (scrollNotification.metrics.maxScrollExtent > 0) {
                      setState(() {
                        _scrollPercent =
                            scrollNotification.metrics.pixels /
                            scrollNotification.metrics.maxScrollExtent;
                      });
                    }
                    return true;
                  },
                  child: SingleChildScrollView(
                    child: Padding(
                      padding:  EdgeInsets.only(right: width(12)),
                      child: Text(
                      widget.title ,
                        textAlign: TextAlign.justify,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Theme.of(context).colorScheme.shadow,
                          height: height(2.5),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Positioned(
                right: 0,
                top: 8,
                child: Container(
                  width: 3,
                  height: greenLineMaxHeight * _scrollPercent.clamp(0.2, 1.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
