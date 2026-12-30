import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/core/const/data_response.dart';
import 'package:ur_comfort_app/features/details/data/data_sources/detail_date_source.dart';
import 'package:ur_comfort_app/features/details/data/models/contact_us_model.dart';

import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';
import 'package:ur_comfort_app/features/details/data/models/teachers_and_images_class_model.dart';

import '../../../../core/api/app_repository.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/errors/network.dart';
import '../../../home_page/data/data_sources/home_data_source.dart';
import '../../domain/repositories/detail_repo.dart';
@LazySingleton(as: DetailRepo)
class DetailRepoImp implements DetailRepo {
  final DetailDataSource detailDataSource;
  final NetworkInfo networkInfo;
  late NetworkRepository networkRepository;

  DetailRepoImp({required this.detailDataSource, required this.networkInfo});

  @override
  DataResponse<DetailModel> detail(String slug) {
    networkRepository = getIt<NetworkRepository>();
    final detail = networkRepository<DetailModel>(
      remoteDataFetcher: () => detailDataSource.detail(slug),
      localDataFetcher: null
    );
    return detail;
  }

  @override
  DataResponse<TeachersAndImagesClassModel> teacherAndImageClass(int classId) {
    networkRepository = getIt<NetworkRepository>();
    final teacherAndImagesClass = networkRepository<TeachersAndImagesClassModel>(
      remoteDataFetcher: () => detailDataSource.teachersAndImageClass(classId),
      localDataFetcher: null
    );
    return teacherAndImagesClass;
  }

  @override
  DataResponse<ContactUsModel> contact() {
    networkRepository = getIt<NetworkRepository>();
    final contactUs = networkRepository<ContactUsModel>(
        remoteDataFetcher: () => detailDataSource.contact(),
        localDataFetcher: null
    );
    return contactUs;
  }
}