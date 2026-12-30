import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/school_car.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_dotted_border.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';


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
