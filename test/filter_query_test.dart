import 'package:flutter_test/flutter_test.dart';
import 'package:ur_comfort_app/features/filters/domain/use_cases/filters_use_case.dart';

void main() {
  test('chosen filters are sent as numbered pairs next to the price range', () {
    final query = FiltersParams(
      type: 'farm',
      page: 2,
      perPage: 10,
      searchText: '',
      minPrice: 1000,
      maxPrice: 5000,
      filters: [
        ['bedrooms', 3],
        ['bathrooms', 2],
      ],
    ).toQueryParams();

    expect(query, {
      'type': 'farm',
      'minPrice': 1000,
      'maxPrice': 5000,
      'page': 2,
      'perPage': 10,
      'filters[0][0]': 'bedrooms',
      'filters[0][1]': 3,
      'filters[1][0]': 'bathrooms',
      'filters[1][1]': 2,
    });
  });

  test('urgent and discounted lists use different names', () {
    Map<String, dynamic> query(int isUrgent) => FiltersParams(
          type: '',
          page: 1,
          perPage: 8,
          searchText: '',
          isUrgent: isUrgent,
        ).toQueryParams();

    expect(query(1), {'isUrgent': 1, 'page': 1, 'perPage': 8});
    expect(query(0), {'discount': 1, 'page': 1, 'perPage': 8});
  });
}
