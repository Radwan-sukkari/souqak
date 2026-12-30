import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ur_comfort_app/features/filters/data/models/get_filters_model.dart';
import 'package:ur_comfort_app/features/filters/domain/use_cases/filters_use_case.dart';
import 'package:ur_comfort_app/features/filters/domain/use_cases/get_filters_use_case.dart';
import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

import '../../../../../core/bloc/app_state_bloc.dart';

part 'filters_event.dart';

part 'filters_state.dart';

@injectable
class FiltersBloc extends Bloc<FiltersEvent, FiltersState> {
  final FiltersUseCase filtersUseCase;
  final GetFiltersUseCase getFiltersUseCase;

  FiltersBloc(this.filtersUseCase, this.getFiltersUseCase)
    : super(FiltersState()) {
    on<FiltersAndSearchEvent>(filtersAndSearchEvent);
    on<GetFiltersEvent>(getFiltersEvent);
  }

  Future<void> filtersAndSearchEvent(
    FiltersAndSearchEvent event,
    Emitter<FiltersState> emit,
  ) async {
    emit(state.copWith(filtersState: const BlocStateData.loading()));
    FiltersParams getFiltersParams = FiltersParams(
      maxPrice: event.maxPrice,
      minPrice: event.minPrice,
      filters: event.filters,
      isUrgent: event.isUrgent,
      type: event.type,
      page: event.page,
      perPage: event.perPage,
      searchText: event.searchText,
      schoolClasses: event.schoolClasses
    );
    final ad = await filtersUseCase(getFiltersParams);
    ad.fold(
      (l) {
        emit(state.copWith(filtersState: const BlocStateData.failed()));
      },
      (r) {
        emit(state.copWith(filtersState: BlocStateData.success(r)));
      },
    );
  }

  Future<void> getFiltersEvent(
    GetFiltersEvent event,
    Emitter<FiltersState> emit,
  ) async {
    emit(state.copWith(getFiltersState: const BlocStateData.loading()));

    final getFilters = await getFiltersUseCase(event.type);
    getFilters.fold(
      (l) {
        emit(state.copWith(getFiltersState: const BlocStateData.failed()));
      },
      (r) {
        emit(state.copWith(getFiltersState: BlocStateData.success(r)));
      },
    );
  }
}
