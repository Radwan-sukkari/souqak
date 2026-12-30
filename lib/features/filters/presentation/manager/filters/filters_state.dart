part of 'filters_bloc.dart';

class FiltersState {
  final BlocStateData<UrgentDiscountModel> filtersState;
  final BlocStateData<GetFiltersModel> getFiltersState;

  const FiltersState({
    this.filtersState = const BlocStateData.init(),
    this.getFiltersState = const BlocStateData.init(),
  });

  copWith({
    BlocStateData<UrgentDiscountModel>? filtersState,
    BlocStateData<GetFiltersModel>? getFiltersState,
  }) => FiltersState(
    filtersState: filtersState ?? this.filtersState,
    getFiltersState: getFiltersState ?? this.getFiltersState,
  );
}
