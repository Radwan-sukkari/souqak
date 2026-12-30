import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/core/api/dio_consumer.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';
import '../../../../core/api/end_points.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/use_cases/filters_use_case.dart';

@injectable
class FilterDataSource extends DioConsumer {
  FilterDataSource({required super.dio});

  Future<UrgentDiscountModel> filters(FiltersParams params) async {
    final response = await get(
      EndPoints.filterAndSearch,
      queryParams: params.toQueryParams(),
    );

    return UrgentDiscountModel.fromJson(response.data);
  }

  Future<GetFiltersModel> getFilters(String type) async {
    Response homePage = await get(
      EndPoints.getFilters,
      queryParams: {"type": type},
    );

    if (homePage.statusCode == 200) {
      return GetFiltersModel.fromJson(homePage.data);
    } else {
      throw ServerException();
    }
  }
}
