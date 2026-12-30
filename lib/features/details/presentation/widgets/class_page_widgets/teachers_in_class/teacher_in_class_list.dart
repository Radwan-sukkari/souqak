import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/class_page_widgets/teachers_in_class/teacher_in_class_widget.dart';

import '../../../../data/models/detail_model.dart';
import '../../../../data/models/teachers_and_images_class_model.dart';

class TeacherInClassList extends StatelessWidget {
  final List<Teacher> teachers;
  const TeacherInClassList({super.key, required this.teachers});

  @override
  Widget build(BuildContext context) {
    return
      GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 178/68,
      ),
      itemCount: teachers.length,
      itemBuilder: (context, index) {
        return TeacherInClassWidget(teacher: teachers[index],);
      },
    );
  }
}