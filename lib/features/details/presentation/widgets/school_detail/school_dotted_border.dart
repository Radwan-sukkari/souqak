import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/choose_study_phase/choose_study_phase.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/school_books.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubble_text/eight_second_class_text.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubble_text/eleven_five_kg3_class_text.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubble_text/nine_third_kg2_class_text.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubble_text/seven_first_kg1_class_text.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubble_text/ten_fourth_class_text.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubble_text/tweleve_six_class_text.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubles/eight_second-class_bubble.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubles/eleven_five_kg3_class_bubble.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubles/nine_third_kg3_class_bubble.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubles/seven_kg1_first_class_bubble.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubles/ten_fourth_class_bubble.dart';
import 'package:ur_comfort_app/features/details/presentation/widgets/school_detail/school_classes/schools_bubles/twelve_six_class_bubble.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import '../../../../../common/size.dart';
import '../../../data/models/detail_model.dart';

class SchoolDottedBorder extends StatefulWidget {
  final UrgentDiscount urgentDiscount;

  const SchoolDottedBorder({super.key, required this.urgentDiscount});

  @override
  State<SchoolDottedBorder> createState() => _SchoolDottedBorderState();
}

class _SchoolDottedBorderState extends State<SchoolDottedBorder> {
  String selectedSchoolPhase = ''; // 'kg', 'initial', or 'secondary'

  // Helper method to find the matching class and return its ID
  int? _findClassId(List<String> nameParts, String type) {
    final matchingClass = widget.urgentDiscount.school?.schoolClasses
        .firstWhere(
          (cls) =>
              nameParts.any((part) => cls.name.contains(part)) &&
              cls.type == type,
        );
    return matchingClass?.id;
  }

  bool _hasMatchingClass(List<String> nameParts, String type) {
    return widget.urgentDiscount.school?.schoolClasses.any(
          (cls) =>
              nameParts.any((part) => cls.name.contains(part)) &&
              cls.type == type,
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      padding: EdgeInsets.all(0),
      color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
      strokeWidth: 2,
      dashPattern: const [4, 6],
      borderType: BorderType.RRect,
      radius: const Radius.circular(8),
      child: SizedBox(
        height: height(340),
        width: width(double.infinity),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ChooseStudyPhase(
              onPhaseSelected: (phase) {
                setState(() {
                  if (phase == 'مرحلة الروضة') {
                    selectedSchoolPhase = 'initial';
                  } else if (phase == 'المرحلة الابتدائية') {
                    selectedSchoolPhase = 'principal';
                  } else {
                    selectedSchoolPhase = 'secondary';
                  }
                });
              },
            ),
            SchoolBooks(),

            // Bubbles - Initial Phase
            if (selectedSchoolPhase == 'initial' &&
                _hasMatchingClass([
                  "kg1",
                ], "initial"))
              SevenKg1FirstClassBubble(
                id:
                _findClassId([
                  "kg1",
                ], "initial") ??
                    0, title: 'طفولة اولى',
              ),

            if (selectedSchoolPhase == 'initial' &&
                _hasMatchingClass([
                  "kg2",
                ], "initial"))
              NineThirdKg2ClassBubble(
                id:
                _findClassId([
                  "kg2",
                ], "initial") ??
                    0, title: 'طفولة ثانية',
              ),

            if (selectedSchoolPhase == 'initial' &&
                _hasMatchingClass([
                  "kg3",
                ], "initial"))
              ElevenFiveKg3ClassBubble(
                id:
                _findClassId([
                  "kg3",
                ], "initial") ??
                    0, title: 'طفولة ثالثة',
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "1st",
                ], "principal"))
              SevenKg1FirstClassBubble(
                id:
                    _findClassId([
                      "1st",
                    ], "principal") ??
                    0, title: 'اول',
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "2nd",
                ], "principal"))
              EightSecondClassBubble(
                id:
                    _findClassId([
                      "2nd",
                    ], "principal") ??
                    0, title: 'ثاني',
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "3rd",
                ], "principal"))
              NineThirdKg2ClassBubble(
                id:
                    _findClassId([
                                     "3rd",

                    ], "principal") ??
                    0, title: 'ثالث',
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "4th"
                ], "principal"))
              TenFourthClassBubble(
                id:
                    _findClassId([
                      "4th",
                    ], "principal") ??
                    0, title: 'رابع',
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "5th",
                ], "principal"))
              ElevenFiveKg3ClassBubble(
                id:
                    _findClassId([
                      "5th",
                    ], "principal") ??
                    0, title: 'خامس',
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "6th",
                ], "principal"))
              TwelveSixClassBubble(
                id:
                    _findClassId([
                      "6th",
                    ], "principal") ??
                    0, title: 'سادس',
              ),

            // Bubbles - Secondary Phase (Middle School)
            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "7th",
                ], "secondary"))
              SevenKg1FirstClassBubble(
                id:
                    _findClassId([
                      "7th",
                    ], "secondary") ??
                    0, title: 'سابع',
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "8th",
                ], "secondary"))
              EightSecondClassBubble(
                id:
                    _findClassId([
                      "8th",
                    ], "secondary") ??
                    0, title: 'ثامن',
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "9th",
                ], "secondary"))
              NineThirdKg2ClassBubble(
                id:
                    _findClassId([
                      "9th",
                    ], "secondary") ??
                    0, title: 'تاسع',
              ),

            // Bubbles - Secondary Phase (High School)
            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "10th",
                ], "secondary"))
              TenFourthClassBubble(
                id:
                    _findClassId([
                      "10th",
                    ], "secondary") ??
                    0, title: 'عاشر',
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "11th",
                ], "secondary"))
              ElevenFiveKg3ClassBubble(
                id:
                    _findClassId([
                      "11th",
                    ], "secondary") ??
                    0, title: 'حادي عشر',
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "12th",
                ], "secondary"))
              TwelveSixClassBubble(
                id:
                    _findClassId([
                      "12th",
                    ], "secondary") ??
                    0, title: 'بكالوريا',
              ),

            // Bubble Texts - Initial Phase



            if (selectedSchoolPhase == 'initial' &&
                _hasMatchingClass([
                  "kg1",
                ], "initial"))
              SevenFirstKg1ClassText(
                text: ' اولى',
                id:
                _findClassId([
                  "kg1",
                ], "initial") ??
                    0,
              ),
            if (selectedSchoolPhase == 'initial' &&
                _hasMatchingClass([
                  "kg2",
                ], "initial"))
              NineThirdKg2ClassText(
                text: ' ثانية',
                id:
                _findClassId([
                  "kg2",
                ], "initial") ??
                    0,
              ), if (selectedSchoolPhase == 'initial' &&
                _hasMatchingClass([
                  "kg3",
                ], "initial"))
              ElevenFiveKg3ClassText(
                text: 'ثالثة',
                id:
                _findClassId([
                  "kg3",
                ], "initial") ??
                    0,
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "1st",
                ], "principal"))
              SevenFirstKg1ClassText(
                text: 'أول',
                id:
                    _findClassId([
                      "1st",
                    ], "principal") ??
                    0,
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "2nd",
                ], "principal"))
              EightSecondClassText(
                text: 'ثاني',
                id:
                    _findClassId([
                      "2nd",
                    ], "principal") ??
                    0,
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "3rd"
                ], "principal"))
              NineThirdKg2ClassText(
                text: 'ثالث',
                id:
                    _findClassId([
                      "3rd"
                    ], "principal") ??
                    0,
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "4th",
                ], "principal"))
              TenFourthClassText(
                text: 'رابع',
                id:
                    _findClassId([
                      "4th",
                    ], "principal") ??
                    0,
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "5th",
                ], "principal"))
              ElevenFiveKg3ClassText(
                text: 'خامس',
                id:
                    _findClassId([
                      "5th",
                    ], "principal") ??
                    0,
              ),

            if (selectedSchoolPhase == 'principal' &&
                _hasMatchingClass([
                  "6th",
                ], "principal"))
              TwelveSixClassText(
                text: 'سادس',
                id:
                    _findClassId([
                      "6th",
                    ], "principal") ??
                    0,
              ),

            // Bubble Texts - Secondary Phase (Middle School)
            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "7th",
                ], "secondary"))
              SevenFirstKg1ClassText(
                text: 'سابع',
                id:
                    _findClassId([
                      "الأول المتوسط",
                      "اول متوسط",
                      "7th",
                    ], "secondary") ??
                    0,
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "8th",
                ], "secondary"))
              EightSecondClassText(
                text: 'ثامن',
                id:
                    _findClassId([
                      "8th",
                    ], "secondary") ??
                    0,
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "9th",
                ], "secondary"))
              NineThirdKg2ClassText(
                text: 'تاسع',
                id:
                    _findClassId([
                      "الثالث المتوسط",
                      "ثالث متوسط",
                      "9th",
                    ], "secondary") ??
                    0,
              ),

            // Bubble Texts - Secondary Phase (High School)
            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "10th",
                ], "secondary"))
              TenFourthClassText(
                text: 'عاشر',
                id:
                    _findClassId([
                      "10th",
                    ], "secondary") ??
                    0,
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "11th",
                ], "secondary"))
              ElevenFiveKg3ClassText(
                text: 'حادي عشر',
                id:
                    _findClassId([
                      "11th",
                    ], "secondary") ??
                    0,
              ),

            if (selectedSchoolPhase == 'secondary' &&
                _hasMatchingClass([
                  "12th",
                ], "secondary"))
              TwelveSixClassText(
                text: 'بكالوريا',
                id:
                    _findClassId([
                      "12th",
                    ], "secondary") ??
                    0,
              ),
          ],
        ),
      ),
    );
  }
}
