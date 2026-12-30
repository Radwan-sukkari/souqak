import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_container/first_data_group_in_detail_container/first_column_in_first_data_group_in_container_row.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/detail_container/first_data_group_in_detail_container/second_column_in_first_data_group_in_container_row.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../../common/size.dart';
import '../../../../../../generated/assets.dart';

class FirstDataGroupInDetailContainerParentRow extends StatelessWidget {
  final UrgentDiscount urgentDiscount;
  final String url;
  const FirstDataGroupInDetailContainerParentRow({super.key, required this.urgentDiscount, required this.url});

  @override
  Widget build(BuildContext context) {
    return       Row(
      children: [
        FirstColumnInFirstDataGroupInContainerRow(urgentDiscount: urgentDiscount, iconUrl: url,),
        Spacer(),
        SecondColumnInFirstDataGroupInContainerRow(urgentDiscount: urgentDiscount,)
      ],
    );

  }
}
