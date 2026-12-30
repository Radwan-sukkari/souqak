import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/home_page/presentation/pages/competitions_detail.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/compettions_model.dart';

class CompetitionsCard extends StatelessWidget {
  final Competition competition;
  const CompetitionsCard({super.key, required this.competition});

  @override
  Widget build(BuildContext context) {
    return
      Hero(
        tag: competition.id??0,
        child: GestureDetector(
          onTap: (){
            context.pushNamed(CompetitionsDetail.name,extra: competition);
          },
          child: DottedBorder(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
          strokeWidth: 1.8,
          dashPattern: const [8, 6],
          borderType: BorderType.RRect,
          radius: const Radius.circular(8),
          child: SizedBox(
            height: height(125),
            width: width(355),
            child: Padding(
              padding:  EdgeInsets.only(top: height(12),left: width(12),right: width(12)),
              child: Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: width(56),
                        height: height(56),
                        child: SvgPicture.asset(
                          "assets/svgs/gift.svg",
                          height: height(56),
                          width: width(56),
                        ),
                      ),
                      SizedBox(width: width(10)),
                      Expanded(
                        child: Text(
                          competition.title??" ",
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).colorScheme.shadow,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height(20),),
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

                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Container(
                        width: width(105),
                        height: height(34),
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
                    ),
                  ),
                ],
              ),
            ),
          ),
              ),
        ),
      );
  }
}
