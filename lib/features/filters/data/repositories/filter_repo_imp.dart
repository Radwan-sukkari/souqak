import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/core/const/data_response.dart';
import 'package:ur_comfort_app/features/filters/data/data_sources/filter_data_source.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/domain/repositories/filters_repo.dart';
import 'package:ur_comfort_app/features/filters/domain/use_cases/filters_use_case.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../core/api/app_repository.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/errors/network.dart';
@LazySingleton(as: FiltersRepo)
class FilterRepoImp implements FiltersRepo{
  final   FilterDataSource filtersDataSource;
  final NetworkInfo networkInfo;
  late NetworkRepository networkRepository;

  FilterRepoImp({required this.filtersDataSource, required this.networkInfo});

  @override
  DataResponse<UrgentDiscountModel> filter(FiltersParams getFiltersParams) {
    networkRepository = getIt<NetworkRepository>();
    final filter = networkRepository<UrgentDiscountModel>(
      remoteDataFetcher: () => filtersDataSource.filters(getFiltersParams),
    );
    return filter;
  }

  @override
  DataResponse<GetFiltersModel> getFilter(String type) {
    networkRepository = getIt<NetworkRepository>();
    final getFilters = networkRepository<GetFiltersModel>(
      remoteDataFetcher: () => filtersDataSource.getFilters(type)
    );
    return getFilters;
  }
}