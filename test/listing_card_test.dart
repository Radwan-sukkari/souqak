import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/main_card_list_part.dart';
import 'package:ur_comfort_app/features/home_page/presentation/widgets/main_card/main_card_list_part/main_card_list_widget.dart';

void main() {
  const listings = {
    'a house': (
      {
        'estate': {'id': 1, 'area': '120', 'rooms': 3, 'floor': '2', 'type': 'شقة'},
      },
      ['المساحة  120 ', 'عدد الغرف  3 ', 'الطابق  2 ', 'النوع: شقة'],
    ),
    'a farm': (
      {
        'farm': {'id': 1, 'size': 4000, 'bathrooms': 2, 'bedrooms': 5},
      },
      ['المساحة  4000 ', 'عدد الحمامات  2 ', 'عدد الغرف  5 '],
    ),
    'a car': (
      {
        'car': {'id': 1, 'model': 'Kia', 'year': '2020', 'kilo': 60000},
      },
      ['الموديل: Kia', 'سنة الصنع: 2020'],
    ),
    'a house with only its area filled in': (
      {
        'estate': {'id': 1, 'area': '90'},
      },
      ['المساحة  90 '],
    ),
  };

  for (final MapEntry(key: name, value: (json, facts)) in listings.entries) {
    testWidgets('the card of $name shows its own facts', (tester) async {
      final listing = UrgentDiscount.fromJson({'id': 1, ...json});

      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(412, 917),
          child: MaterialApp(
            home: Scaffold(
              body: MainCardListPart(
                car: listing.car,
                farm: listing.farm,
                estate: listing.estate,
                electronic: listing.mobileAndLaptop,
                building: listing.building,
                school: listing.school,
              ),
            ),
          ),
        ),
      );

      final shown = tester.widgetList<MainCardListWidget>(find.byType(MainCardListWidget));
      expect(shown.map((fact) => fact.title), facts);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    });
  }
}
