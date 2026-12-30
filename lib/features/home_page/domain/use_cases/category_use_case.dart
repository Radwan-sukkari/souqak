import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/home_page/domain/repositories/home_page_repo.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/category_model.dart';
@lazySingleton
class CategoryUseCase {
  final HomeRepo homeRepo;

  CategoryUseCase({required this.homeRepo});

  DataResponse<CategoryModel> call() => homeRepo.category();


}