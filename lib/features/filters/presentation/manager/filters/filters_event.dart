part of 'filters_bloc.dart';

abstract class FiltersEvent {}

class FiltersAndSearchEvent extends FiltersEvent {
  final String type;
  final int page;
  final int perPage;
  final String searchText;
  int? isUrgent;
  List<List>? filters;
  int? minPrice;
  int? maxPrice;
  List?schoolClasses;

  FiltersAndSearchEvent({
    required this.type,
    required this.page,
    required this.perPage,
    required this.searchText,
    this.isUrgent,
    this.filters,
    this.maxPrice,
    this.minPrice,
    this.schoolClasses,
  });
}

class GetFiltersEvent extends FiltersEvent {
  final String type;

  GetFiltersEvent({required this.type});
}
