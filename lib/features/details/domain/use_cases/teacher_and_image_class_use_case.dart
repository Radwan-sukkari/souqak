import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/details/data/models/teachers_and_images_class_model.dart';
import 'package:ur_comfort_app/features/details/domain/repositories/detail_repo.dart';

import '../../../../core/const/data_response.dart';
@lazySingleton
class TeachersAndImagesClassUseCase {
  final DetailRepo detailRepo;

  TeachersAndImagesClassUseCase({required this.detailRepo});

  DataResponse<TeachersAndImagesClassModel> call(int classId) =>
      detailRepo.teacherAndImageClass(classId);
}
