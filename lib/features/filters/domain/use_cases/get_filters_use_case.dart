import 'package:injectable/injectable.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/get_filters_model.dart';
import '../repositories/filters_repo.dart';
@lazySingleton
class GetFiltersUseCase{
  final FiltersRepo filtersRepo;

  GetFiltersUseCase({required this.filtersRepo});
  DataResponse<GetFiltersModel>call(String type)=>filtersRepo.getFilter(type);

}