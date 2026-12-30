
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/domain/use_cases/filters_use_case.dart';

import '../../../../core/const/data_response.dart';
import '../../../home_page/data/models/urgent_discount_model.dart';

abstract class FiltersRepo{
  // this api for search and  filter  result and for category items (on home page when press on type)
  DataResponse<UrgentDiscountModel>filter(FiltersParams getFiltersParams);

  DataResponse<GetFiltersModel>getFilter(String type);
}