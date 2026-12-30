
import 'package:flutter/material.dart';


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
