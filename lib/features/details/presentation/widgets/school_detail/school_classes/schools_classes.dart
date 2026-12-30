import 'dart:ui';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/choose_study_phase/choose_study_phase.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/school_car.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_dotted_border.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../common/size.dart';
import '../../detail_container/dotted_section/dotted_section_content.dart';

class SchoolsClasses extends StatelessWidget {
  final UrgentDiscount urgentDiscount;
  const SchoolsClasses({super.key, required this.urgentDiscount});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SchoolDottedBorder(urgentDiscount: urgentDiscount,),
        SchoolCar(),
      ],
    );
  }
}
