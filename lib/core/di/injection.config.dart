// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;

import '../../features/details/data/data_sources/detail_date_source.dart'
    as _i30;
import '../../features/details/data/repositories/detail_repo_imp.dart' as _i291;
import '../../features/details/domain/repositories/detail_repo.dart' as _i651;
import '../../features/details/domain/use_cases/contact_us_use_case.dart'
    as _i894;
import '../../features/details/domain/use_cases/deatil_use_case.dart' as _i639;
import '../../features/details/domain/use_cases/teacher_and_image_class_use_case.dart'
    as _i444;
import '../../features/details/presentation/manager/detail/detail_bloc.dart'
    as _i922;
import '../../features/details/presentation/manager/image_display/display_image_bloc.dart'
    as _i550;
import '../../features/filters/data/data_sources/filter_data_source.dart'
    as _i979;
import '../../features/filters/data/repositories/filter_repo_imp.dart' as _i679;
import '../../features/filters/domain/repositories/filters_repo.dart' as _i28;
import '../../features/filters/domain/use_cases/filters_use_case.dart' as _i873;
import '../../features/filters/domain/use_cases/get_filters_use_case.dart'
    as _i672;
import '../../features/filters/presentation/manager/filters/filters_bloc.dart'
    as _i46;
import '../../features/filters/presentation/manager/select_category/select_category_bloc.dart'
    as _i487;
import '../../features/home_page/data/data_sources/home_data_source.dart'
    as _i516;
import '../../features/home_page/data/repositories/home_repo_imp.dart' as _i857;
import '../../features/home_page/domain/repositories/home_page_repo.dart'
    as _i160;
import '../../features/home_page/domain/use_cases/ad_use_case.dart' as _i796;
import '../../features/home_page/domain/use_cases/category_use_case.dart'
    as _i673;
import '../../features/home_page/domain/use_cases/competition_use_case.dart'
    as _i780;
import '../../features/home_page/domain/use_cases/urgent_discount_use_case.dart'
    as _i1012;
import '../../features/home_page/presentation/manager/home_page/home_page_bloc.dart'
    as _i364;
import '../api/app_repository.dart' as _i1;
import '../errors/network.dart' as _i688;
import 'injection.dart' as _i464;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.factory<_i361.BaseOptions>(() => appModule.dioOption);
    gh.factory<_i550.DisplayImageBloc>(() => _i550.DisplayImageBloc());
    gh.factory<_i487.SelectCategoryBloc>(() => _i487.SelectCategoryBloc());
    gh.singleton<_i974.Logger>(() => appModule.logger);
    gh.factory<_i688.NetworkInfo>(() => _i688.NetworkInfoImpl());
    gh.factory<_i1.NetworkRepository>(
      () => _i1.NetworkRepository(networkInfo: gh<_i688.NetworkInfo>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => appModule.dio(gh<_i361.BaseOptions>(), gh<_i974.Logger>()),
    );
    gh.factory<_i30.DetailDataSource>(
      () => _i30.DetailDataSource(dio: gh<_i361.Dio>()),
    );
    gh.factory<_i979.FilterDataSource>(
      () => _i979.FilterDataSource(dio: gh<_i361.Dio>()),
    );
    gh.factory<_i516.HomeDataSource>(
      () => _i516.HomeDataSource(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i28.FiltersRepo>(
      () => _i679.FilterRepoImp(
        filtersDataSource: gh<_i979.FilterDataSource>(),
        networkInfo: gh<_i688.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i672.GetFiltersUseCase>(
      () => _i672.GetFiltersUseCase(filtersRepo: gh<_i28.FiltersRepo>()),
    );
    gh.lazySingleton<_i651.DetailRepo>(
      () => _i291.DetailRepoImp(
        detailDataSource: gh<_i30.DetailDataSource>(),
        networkInfo: gh<_i688.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i873.FiltersUseCase>(
      () => _i873.FiltersUseCase(filterRepo: gh<_i28.FiltersRepo>()),
    );
    gh.factory<_i46.FiltersBloc>(
      () => _i46.FiltersBloc(
        gh<_i873.FiltersUseCase>(),
        gh<_i672.GetFiltersUseCase>(),
      ),
    );
    gh.lazySingleton<_i160.HomeRepo>(
      () => _i857.HomeRepoImp(
        homeDataSource: gh<_i516.HomeDataSource>(),
        networkInfo: gh<_i688.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i796.AdUseCase>(
      () => _i796.AdUseCase(homeRepo: gh<_i160.HomeRepo>()),
    );
    gh.lazySingleton<_i673.CategoryUseCase>(
      () => _i673.CategoryUseCase(homeRepo: gh<_i160.HomeRepo>()),
    );
    gh.lazySingleton<_i780.CompetitionsUseCase>(
      () => _i780.CompetitionsUseCase(homeRepo: gh<_i160.HomeRepo>()),
    );
    gh.lazySingleton<_i1012.UrgentDiscountUseCase>(
      () => _i1012.UrgentDiscountUseCase(homeRepo: gh<_i160.HomeRepo>()),
    );
    gh.lazySingleton<_i894.ContactUsUseCase>(
      () => _i894.ContactUsUseCase(detailRepo: gh<_i651.DetailRepo>()),
    );
    gh.lazySingleton<_i639.DetailUseCase>(
      () => _i639.DetailUseCase(detailRepo: gh<_i651.DetailRepo>()),
    );
    gh.lazySingleton<_i444.TeachersAndImagesClassUseCase>(
      () => _i444.TeachersAndImagesClassUseCase(
        detailRepo: gh<_i651.DetailRepo>(),
      ),
    );
    gh.factory<_i364.HomePageBloc>(
      () => _i364.HomePageBloc(
        gh<_i796.AdUseCase>(),
        gh<_i673.CategoryUseCase>(),
        gh<_i1012.UrgentDiscountUseCase>(),
        gh<_i780.CompetitionsUseCase>(),
      ),
    );
    gh.factory<_i922.DetailBloc>(
      () => _i922.DetailBloc(
        gh<_i639.DetailUseCase>(),
        gh<_i444.TeachersAndImagesClassUseCase>(),
        gh<_i894.ContactUsUseCase>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i464.AppModule {}
