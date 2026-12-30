import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_hours_work_pos.dart';

import '../widgets/back_button.dart';
import '../widgets/detail_container/detail_container.dart';
import '../widgets/detail_container/detail_container_column.dart';
import '../widgets/detail_container/detail_main_image.dart';

class SchoolsDetailsPage extends StatelessWidget {
  final String slug;
  static String name = "schools_details_page";
  static String path = "/schools_details_page";

  const SchoolsDetailsPage({super.key, required this.slug});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // DetailMainImage(url: '',),
          // DetailContainerBackGround(),
          // DetailContainerColumn(isSchool: true),
          // SchoolHoursWorkPos(),
          // BackDetailButton(),
          // Content column
        ],
      ),
    );
  }
}
