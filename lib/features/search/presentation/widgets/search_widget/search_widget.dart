import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/details/presentation/pages/details_page.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../generated/assets.dart';

class SearchWidget extends StatelessWidget {
  final UrgentDiscount urgentDiscount;

  const SearchWidget({super.key, required this.urgentDiscount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          context.pushReplacementNamed(
            DetailsPage.name,
            queryParameters: {
              "slug": urgentDiscount.slug,
              "isSchool":
                  urgentDiscount.school != null
                      ? true.toString()
                      : false.toString(),
            },
          );
        },
        child: Container(
          height: height(123),
          width: width(363),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onPrimary,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 2),
                blurRadius: 6,
                color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.25),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width(10),
              vertical: height(10),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: urgentDiscount.primaryImage?.url ?? "",
                    width: width(100),
                    height: height(100),
                    fit: BoxFit.fill,
                    placeholder:
                        (context, url) => Container(
                          color:
                              Colors
                                  .grey[300], // Placeholder color while loading
                        ),
                    errorWidget: (context, url, error) => Center(
                      child: Image.asset(
                        Assets.imagesLogo, // أو المسار المباشر: 'assets/images/logo.png'
                        fit: BoxFit.cover,    // ممكن تغيّرها حسب التصميم
                      ),
                    ),
                    // Error widget if image fails to load
                  ),
                ),
                SizedBox(width: width(12)),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: height(10),
                  children: [
                    SizedBox(height: height(5)),
                    SizedBox(
                      width: width(190),
                      child: Text(
                        urgentDiscount.title ?? " النبذة غير متوفرة",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium!.copyWith(
                          color: Theme.of(context).colorScheme.shadow,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    SizedBox(
                      width: width(190),
                      child: Text(
                        urgentDiscount.address ?? "الموقع غير متوفر",
                        overflow: TextOverflow.ellipsis,

                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                    if (urgentDiscount.school == null)
                      Text(
                        urgentDiscount.price != null
                            ? "${NumberFormat("#,##0", "en_US").format(urgentDiscount.price)} \$"
                            : "السعر غير متوفر",
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Theme.of(context).colorScheme.shadow,
                          fontWeight: FontWeight.w600,
                          fontSize: 17,
                        ),
                      ),
                    if (urgentDiscount.school != null)
                      SizedBox(
                        width: width(200),
                        child: Text(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          "أوقات الدوام: ${urgentDiscount.school?.workingDuration ?? ""}",
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall!.copyWith(
                            color: Theme.of(context).colorScheme.shadow,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
