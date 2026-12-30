part of 'home_page_bloc.dart';

abstract class HomePageEvent {}

class AdEvent extends HomePageEvent {}

class CategoryEvent extends HomePageEvent {}

class UrgentEvent extends HomePageEvent {
  final String type;

  UrgentEvent({required this.type});
}

class DiscountEvent extends HomePageEvent {
  final String type;

  DiscountEvent({required this.type});
}

class CompetitionEvent extends HomePageEvent {}
