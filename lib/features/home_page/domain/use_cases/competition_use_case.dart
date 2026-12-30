import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/home_page/domain/repositories/home_page_repo.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/compettions_model.dart';
@lazySingleton
class CompetitionsUseCase {
  final HomeRepo homeRepo;

  CompetitionsUseCase({required this.homeRepo});

  DataResponse<CompetitionModel> call() => homeRepo.competition();
}
