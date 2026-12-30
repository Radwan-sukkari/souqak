import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import '../../../../../../../common/size.dart';

class ChooseStudyPhase extends StatefulWidget {
  final Function(String) onPhaseSelected;

  const ChooseStudyPhase({super.key, required this.onPhaseSelected});

  @override
  State<ChooseStudyPhase> createState() => _ChooseStudyPhaseState();
}

class _ChooseStudyPhaseState extends State<ChooseStudyPhase> {
  String? selectedPhase;
  final phases = [
    'مرحلة الروضة',
    'المرحلة الابتدائية',
    'المرحلة الإعدادية والثانوية',
  ];

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: width(0),
      top: -height(0),
      child: DottedBorder(
        padding: EdgeInsets.all(0),
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
        strokeWidth: 2.5,
        dashPattern: const [10, 6],
        borderType: BorderType.RRect,
        radius: const Radius.circular(2),
        child: SizedBox(
          height: height(40),
          width: width(169),
          child: Container(
            height: height(double.infinity),
            width: width(double.infinity),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: Theme.of(context).colorScheme.onPrimary,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 2),
                  blurRadius: 11,
                  color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.1),
                ),
              ],
            ),
            child: DropdownButtonHideUnderline(  // This removes the underline
              child: DropdownButton<String>(
                value: selectedPhase,
                hint: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width(8)),
                  child: Text(
                    'اختر المرحلة',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                items: phases.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: width(8)),
                      child: Text(
                        value,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedPhase = newValue;
                  });
                  widget.onPhaseSelected(newValue!);
                },
                isExpanded: true,
                icon: Padding(
                  padding: EdgeInsets.only(right: width(8)),
                  child: Icon(
                    Icons.keyboard_arrow_down_outlined,
                    size: 35,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                dropdownColor: Theme.of(context).colorScheme.onPrimary,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ),
    );
  }
}