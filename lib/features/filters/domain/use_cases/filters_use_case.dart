import 'package:injectable/injectable.dart';

import '../../../../core/const/data_response.dart';
import '../../../home_page/data/models/urgent_discount_model.dart';
import '../repositories/filters_repo.dart';

@lazySingleton
class FiltersUseCase {
  final FiltersRepo filterRepo;

  FiltersUseCase({required this.filterRepo});

  DataResponse<UrgentDiscountModel> call(FiltersParams getFiltersParams) =>
      filterRepo.filter(getFiltersParams);
}

class FiltersParams {
  final String type;
  final int page;
  final int perPage;
  final String searchText;
  final int? isUrgent; // 1: urgent, 0: discount
  final List<List>? filters;
  final int? minPrice;
  final int? maxPrice;
final List?schoolClasses;
  FiltersParams({
    required this.type,
    required this.page,
    required this.perPage,
    required this.searchText,
    this.isUrgent,
    this.filters,
    this.minPrice,
    this.maxPrice,
    this.schoolClasses,
  });

  Map<String, dynamic> toQueryParams() {
    final queryParams = <String, dynamic>{
      if (type.isNotEmpty) "type": type,
      if (searchText.isNotEmpty) "text": searchText,
      if (isUrgent != null) (isUrgent == 1 ? "isUrgent" : "discount"): 1,
      if (minPrice != null) "minPrice": minPrice,
      if (maxPrice != null) "maxPrice": maxPrice,
      "page": page,
      "perPage": perPage,
    };

    if (filters != null) {
      for (int i = 0; i < filters!.length; i++) {
        final filter = filters![i];
        if (filter.length == 2) {
          queryParams['filters[$i][0]'] = filter[0];
          queryParams['filters[$i][1]'] = filter[1];
        }
      }
    }

    // إضافة schoolClasses بشكل مفهرس
    if (schoolClasses != null) {
      for(int i=0;i<schoolClasses!.length;i++) {
        queryParams['schoolClasses[$i]'] = schoolClasses![i];
      }

    }

    return queryParams;
  }
}
