part of 'select_category_bloc.dart';

abstract class SelectCategoryEvent {}
class FilterHomeEvent extends SelectCategoryEvent {
  final int index;
  final String idName;

  FilterHomeEvent({required this.index, required this.idName});
}