import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/app_bar/seond_app_bar.dart';

import '../../../../common/size.dart';
import '../../data/models/ad_model.dart';

class AdDetail extends StatelessWidget {
  final Ad ad;
  static String name = "ad_detail";
  static String path = "/ad_detail";

  const AdDetail({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:SecondAppBar(title: "تفاصيل الاعلان"),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dotted border wrapping the photo
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(width: 2, color:Theme.of(context).colorScheme.primary),
                
                ),
                child: Padding(
                  padding:  EdgeInsets.all(4),
                  child: Hero(
                    tag: ad.id??"",
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: CachedNetworkImage(
                        imageUrl: ad.image?.url??"",
                        height: height(520),
                        width: double.infinity,
                        fit: BoxFit.contain,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[200],
                          height: height(550),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[200],
                          height: height(550),
                          child: Icon(Icons.error),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Second dotted border for text content
              DottedBorder(
                padding: EdgeInsets.all(16),
                color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
                strokeWidth: 2.5,
                dashPattern: const [10, 6],
                borderType: BorderType.RRect,
                radius: const Radius.circular(8),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ad.title??"",
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      // Add more ad details here as needed
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}