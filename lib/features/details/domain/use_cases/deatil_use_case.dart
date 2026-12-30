import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/details/domain/repositories/detail_repo.dart';

import '../../../../core/const/data_response.dart';
import '../../data/models/detail_model.dart';
@lazySingleton
class DetailUseCase {
  final DetailRepo detailRepo;

  DetailUseCase({required this.detailRepo});
  DataResponse<DetailModel>call(String slug) => detailRepo.detail(slug);


}