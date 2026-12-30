part of 'filter_bloc.dart';

abstract class HomeFilterEvent {}
class FilterHomeEvent extends HomeFilterEvent{
  final int index;

  FilterHomeEvent({required this.index});
}
