import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/core/const/data_response.dart';
import 'package:ur_comfort_app/features/home_page/data/data_sources/home_data_source.dart';
import 'package:ur_comfort_app/features/home_page/data/models/ad_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/category_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/compettions_model.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../core/api/app_repository.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/errors/network.dart';
import '../../domain/repositories/home_page_repo.dart';

@LazySingleton(as: HomeRepo)
class HomeRepoImp implements HomeRepo {
  final HomeDataSource homeDataSource;
  final NetworkInfo networkInfo;
  late NetworkRepository networkRepository;

  HomeRepoImp({required this.homeDataSource, required this.networkInfo});

  @override
  DataResponse<AdModel> ad() {
    networkRepository = getIt<NetworkRepository>();
    final ad = networkRepository<AdModel>(
      remoteDataFetcher: () => homeDataSource.ad(),
      localDataFetcher: null,
    );
    return ad;
  }

  @override
  DataResponse<CategoryModel> category() {
    networkRepository = getIt<NetworkRepository>();
    final category = networkRepository<CategoryModel>(
      remoteDataFetcher: () => homeDataSource.category(),
      localDataFetcher: null,
    );
    return category;
  }

  @override
  DataResponse<UrgentDiscountModel> urgentDiscount(int isUrgent, String type) {
    networkRepository = getIt<NetworkRepository>();
    final urgentDiscount = networkRepository<UrgentDiscountModel>(
      remoteDataFetcher: () => homeDataSource.urgentDiscount(isUrgent, type),
      localDataFetcher: null,
    );
    return urgentDiscount;
  }

  @override
  DataResponse<CompetitionModel> competition() {
    networkRepository = getIt<NetworkRepository>();
    final competition = networkRepository<CompetitionModel>(
      remoteDataFetcher: () => homeDataSource.competition(),
      localDataFetcher: null,
    );
    return competition;
  }
}
