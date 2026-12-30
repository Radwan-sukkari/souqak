import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_container/dotted_section/dotted_section.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_container/first_data_group_in_detail_container/first_data_group_in_detail_contianer_parent_row.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_classes.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import '../../../../../common/size.dart';
import '../contact_us/contact_us_row.dart';
import '../hexagonal_image/hexagonal_items.dart';
import '../school_detail/school_mangement/school_mangement.dart';

class DetailContainerColumn extends StatelessWidget {
  final bool isSchool;
final UrgentDiscount urgentDiscount;
final String iconUrl;
  const DetailContainerColumn({super.key, required this.isSchool, required this.urgentDiscount, required this.iconUrl});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: height(220),
      left: 0,
      right: 0,
      bottom: 0,
      child: Padding(
        padding: EdgeInsets.only(
          top: height(20),
          right: width(20),
          left: width(20),
          bottom: height(8)
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FirstDataGroupInDetailContainerParentRow(urgentDiscount: urgentDiscount, url: iconUrl,),
              SizedBox(height: height(22)),
              DottedSection(urgentDiscount: urgentDiscount,),
              SizedBox(height: height(5)),
              Divider(color: Theme.of(context).colorScheme.outline),
              isSchool
                  ? Text(
                    "الادارة",
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Theme.of(context).colorScheme.shadow,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                  : SizedBox.shrink(),
              isSchool ? SizedBox(height: height(12)) : SizedBox.shrink(),
              isSchool ? SchoolManagement(urgentDiscount: urgentDiscount,) : SizedBox.shrink(),
              isSchool ? SizedBox(height: height(12)) : SizedBox.shrink(),
              isSchool
                  ? Divider(color: Theme.of(context).colorScheme.outline)
                  : SizedBox.shrink(),
              isSchool ? SizedBox(height: height(17)) : SizedBox.shrink(),

              isSchool
                  ? Text(
                    "الصفوف",
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Theme.of(context).colorScheme.shadow,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                  : SizedBox.shrink(),
              isSchool ? SizedBox(height: height(35)) : SizedBox.shrink(),
              //صفوف المدرسة
              isSchool ? SchoolsClasses(urgentDiscount: urgentDiscount,) : SizedBox.shrink(),
              isSchool ? SizedBox(height: height(12)) : SizedBox.shrink(),
              isSchool
                  ? Divider(color: Theme.of(context).colorScheme.outline)
                  : SizedBox.shrink(),
              isSchool ? SizedBox(height: height(12)) : SizedBox.shrink(),
        urgentDiscount.media!.isNotEmpty?      Text(
                isSchool ? "الأنشطة" : "الصور",
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.shadow,
                  fontWeight: FontWeight.w500,
                ),
              ):Container(),

              HexagonalItems(urgentDiscount: urgentDiscount,),
              SizedBox(height: height(10)),
              ContactUsRow(),
              SizedBox(height: height(15),)
            ],
          ),
        ),
      ),
    );
  }
}
