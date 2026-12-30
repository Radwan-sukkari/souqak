import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/home_page/domain/repositories/home_page_repo.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/ad_model.dart';
@lazySingleton
class AdUseCase {
  final HomeRepo homeRepo;

  AdUseCase({required this.homeRepo});

  DataResponse<AdModel> call() => homeRepo.ad();
}
