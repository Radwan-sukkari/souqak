import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/app_bar/seond_app_bar.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/data/models/compettions_model.dart';
import 'package:url_launcher/url_launcher.dart';

class CompetitionsDetail extends StatelessWidget {
  final Competition competition;
  static String name = "competitions_detail";
  static String path = "/competitions_detail";

  const CompetitionsDetail({super.key, required this.competition});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SecondAppBar(title: "تفاصيل المسابقة"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: DottedBorder(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
                strokeWidth: 1.8,
                dashPattern: const [8, 6],
                borderType: BorderType.RRect,
                radius: const Radius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      competition.title??" ",
                      style: Theme.of(context).textTheme.titleMedium!
                          .copyWith(fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: height(15)),
            // "شارك الآن" Button
            GestureDetector(
              onTap: () async {
                final url = competition.url;
                if (url != null && await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                } else {
                  // Show error or fallback
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('لا يمكن فتح الرابط')),
                  );
                }
              },

              child: Container(
                width: width(230),
                height: height(37),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).colorScheme.tertiaryContainer,
                ),
                child: Center(
                  child: Text(
                    "شارك الان",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ),          ],
        ),
      ),
    );
  }
}
