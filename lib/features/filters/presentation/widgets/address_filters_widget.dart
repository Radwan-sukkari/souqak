import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common/size.dart';
import '../../../../core/const/app_image.dart';

class AddressFiltersWidget extends StatelessWidget {
  final TextEditingController controller;
  const AddressFiltersWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: height(50),
      width: width(364),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceTint.withOpacity(0.07),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: width(10),),
          Expanded(
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "قم بكتابة اسم منطقة او عدة مناطق ......",
                hintStyle: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.tertiary,
                  fontWeight: FontWeight.w400,
                ),
              ),
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.tertiary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(11.0),
            child: Icon(
              Icons.location_on_outlined,
              size: 24,
              color: Theme.of(context).colorScheme.shadow.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}
