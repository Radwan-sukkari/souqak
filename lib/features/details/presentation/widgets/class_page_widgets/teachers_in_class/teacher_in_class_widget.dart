import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/features/details/data/models/teachers_and_images_class_model.dart';
import 'package:ur_comfort_app/generated/assets.dart';

class TeacherInClassWidget extends StatelessWidget {
  final Teacher teacher;
  const TeacherInClassWidget({super.key, required this.teacher});

  @override
  Widget build(BuildContext context) {
    final imageUrl = teacher.image?.url;
    final isValidImage = imageUrl != null &&
        imageUrl.isNotEmpty &&
        imageUrl.startsWith('http');

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 4.1,
            color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.22),
          ),
        ],
        color: Theme.of(context).colorScheme.onPrimary,
      ),
      child: Row(
        children: [
          // الشريط الجانبي الملون
          Container(
            height: double.infinity,
            width: width(8),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(4),
                bottomRight: Radius.circular(4),
              ),
              color: Theme.of(context).colorScheme.primary,
            ),
          ),

          SizedBox(width: width(0.2)),

          // صورة المعلم
          isValidImage
              ? CachedNetworkImage(
            imageUrl: imageUrl,
            width: width(69),
            height: height(68),
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              width: width(69),
              height: height(68),
              color: Colors.grey[200],
              child: const Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => Container(
              width: width(69),
              height: height(68),
              color: Colors.grey[200],
              child: const Icon(Icons.broken_image, color: Colors.red),
            ),
          )
              : Container(
            margin: EdgeInsets.only(top: height(10)),
                child: Image.asset(
                            Assets.imagesLogo,
                            width: width(69),
                            height: height(69),
                            fit: BoxFit.cover,
                          ),
              ),

          SizedBox(width: width(10)),

          // اسم المعلم ولقبه
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  teacher.name,
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontSize: 10),
                ),
                SizedBox(height: height(5)),
                Container(
                  margin: const EdgeInsets.only(left: 7),
                  child: Text(
                    teacher.jobTitle,
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
